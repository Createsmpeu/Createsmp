# Create SMP server setup tool

## Windows

1. Install 64-bit Java 21.
2. Download this repository as a ZIP, then extract it.
3. Keep prepare-server.bat and prepare-server.ps1 in the same tools folder.
4. Double-click prepare-server.bat.
5. The script downloads the published modpack-v1.0.1 release, verifies its SHA-256 hash, extracts the modpack, removes 14 client-only mods, copies common/server configs, downloads the official NeoForge 21.1.268 installer, and installs the server.
6. Read the Minecraft EULA and accept it manually only if you agree. Then start via start-server.bat.

## GitHub Actions alternative

Open the Actions tab, select Build Create SMP server pack, and click Run workflow. When it finishes, the workflow publishes the ZIP as the server-pack-v1.0.0 GitHub Release and also stores a temporary Actions artifact for 14 days.

The tool does not silently accept the Minecraft EULA and does not overwrite an existing server/world folder. It prepares a server pack; it does not provide a 24/7 host.

The pack has not yet been tested in a live dedicated-server runtime. If the first start fails, provide logs/latest.log and the crash report.
