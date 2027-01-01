import io
import json
import os
import re
import subprocess
import time
import zipfile
from pathlib import Path

from google.oauth2.credentials import Credentials
from googleapiclient.discovery import build
from googleapiclient.http import MediaFileUpload, MediaIoBaseDownload

ROOT = Path(__file__).resolve().parents[1]
SERVER = ROOT / "tools" / "CreateSMP-Server-Pack"
BACKUP_NAME = "CreateSMP-world-backup.zip"
FOLDER_ID = os.environ["GDRIVE_FOLDER_ID"]
TOKEN_JSON = os.environ["GDRIVE_TOKEN_JSON"]
SESSION_SECONDS = 5 * 60 * 60 + 30 * 60  # 5 hours 30 minutes
VOICE_HOST = os.environ.get("PLAYIT_VOICE_HOST", "").strip()


def drive_service():
    info = json.loads(TOKEN_JSON)
    creds = Credentials.from_authorized_user_info(
        info, scopes=["https://www.googleapis.com/auth/drive"]
    )
    return build("drive", "v3", credentials=creds, cache_discovery=False)


def restore_world(service):
    query = f"'{FOLDER_ID}' in parents and name = '{BACKUP_NAME}' and trashed = false"
    result = service.files().list(
        q=query, orderBy="modifiedTime desc", pageSize=1,
        fields="files(id,name,modifiedTime)"
    ).execute()
    files = result.get("files", [])
    if not files:
        print("No previous world backup found; a new world will be created.")
        return
    file_id = files[0]["id"]
    target = ROOT / BACKUP_NAME
    request = service.files().get_media(fileId=file_id)
    with io.FileIO(target, "wb") as output:
        downloader = MediaIoBaseDownload(output, request)
        done = False
        while not done:
            _, done = downloader.next_chunk()
    with zipfile.ZipFile(target) as archive:
        archive.extractall(SERVER)
    target.unlink()
    print(f"Restored backup: {files[0]['modifiedTime']}")


def backup_world(service):
    world = SERVER / "world"
    if not world.exists():
        raise RuntimeError(
            "The server world folder was not found; refusing to upload an empty backup. "
            "Check minecraft-server.log for a startup error."
        )
    archive_path = ROOT / BACKUP_NAME
    with zipfile.ZipFile(archive_path, "w", zipfile.ZIP_DEFLATED) as archive:
        for path in SERVER.rglob("*"):
            if not path.is_file():
                continue
            relative = path.relative_to(SERVER)
            if relative.parts and relative.parts[0] in {
                "logs", "libraries", "versions", "crash-reports"
            }:
                continue
            archive.write(path, relative.as_posix())
    query = f"'{FOLDER_ID}' in parents and name = '{BACKUP_NAME}' and trashed = false"
    existing = service.files().list(
        q=query, pageSize=20, fields="files(id)"
    ).execute().get("files", [])
    media = MediaFileUpload(
        str(archive_path), mimetype="application/zip", resumable=True
    )
    if existing:
        service.files().update(
            fileId=existing[0]["id"], media_body=media
        ).execute()
    else:
        service.files().create(
            body={"name": BACKUP_NAME, "parents": [FOLDER_ID]},
            media_body=media, fields="id"
        ).execute()
    # GitHub Actions runners are temporary; leave the local archive for runner cleanup.
    # On Windows the upload object may still hold the file open here.
    print("World backup uploaded to Google Drive.")



def configure_voicechat():
    if not VOICE_HOST:
        print("PLAYIT_VOICE_HOST is not set; leaving Simple Voice Chat host unchanged.")
        return

    config_dir = SERVER / "config" / "voicechat"
    config_dir.mkdir(parents=True, exist_ok=True)
    config_path = config_dir / "voicechat-server.properties"

    content = config_path.read_text(encoding="utf-8") if config_path.exists() else ""

    def set_property(text, key, value):
        line = f"{key}={value}"
        pattern = re.compile(rf"(?m)^\\s*{re.escape(key)}\\s*=.*$")
        if pattern.search(text):
            return pattern.sub(lambda _match: line, text, count=1)
        if text and not text.endswith("\\n"):
            text += "\\n"
        return text + line + "\\n"

    # Simple Voice Chat listens locally on UDP 24454. Playit exposes the
    # public endpoint separately, so only voice_host uses the public port.
    content = set_property(content, "port", "24454")
    content = set_property(content, "bind_address", "")
    content = set_property(content, "voice_host", VOICE_HOST)
    config_path.write_text(content, encoding="utf-8")

    voicechat_mods = [
        path for path in (SERVER / "mods").glob("*.jar")
        if "voicechat" in path.name.lower()
    ]
    if voicechat_mods:
        print("Simple Voice Chat server mod detected.")
    else:
        print(
            "WARNING: No Simple Voice Chat JAR was found in the server mods folder. "
            "The public voice endpoint was written, but voice chat will not work "
            "until the mod is installed on the server."
        )
    print(f"Simple Voice Chat public endpoint configured: {VOICE_HOST}")


def main():
    service = drive_service()
    restore_world(service)

    if not (SERVER / "run.bat").exists():
        raise RuntimeError(
            "NeoForge run.bat is missing. Server preparation did not finish."
        )

    # The user confirmed that they have read and accepted the Minecraft EULA.
    (SERVER / "eula.txt").write_text(
        "# Minecraft EULA accepted by the server owner. "
        "See https://aka.ms/MinecraftEULA.\n"
        "eula=true\n",
        encoding="ascii",
    )
    print("Minecraft EULA acceptance file created.")
    configure_voicechat()

    log = ROOT / "minecraft-server.log"
    with log.open("w", encoding="utf-8") as output:
        process = subprocess.Popen(
            ["cmd", "/c", "run.bat", "nogui"],
            cwd=SERVER,
            stdin=subprocess.PIPE,
            stdout=output,
            stderr=subprocess.STDOUT,
            text=True,
        )
        print(
            "Minecraft server process started. "
            "This runner is not publicly reachable by players."
        )
        try:
            deadline = time.monotonic() + SESSION_SECONDS
            while time.monotonic() < deadline:
                if process.poll() is not None:
                    raise RuntimeError(
                        "Minecraft server exited before the session finished. "
                        "Check the uploaded minecraft-server.log artifact."
                    )
                time.sleep(min(30, max(1, deadline - time.monotonic())))
        finally:
            if process.poll() is None:
                process.stdin.write("stop\n")
                process.stdin.flush()
                try:
                    process.wait(timeout=180)
                except subprocess.TimeoutExpired:
                    process.kill()
                    process.wait()

    backup_world(service)


if __name__ == "__main__":
    main()
