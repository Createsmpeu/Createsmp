# Create SMP sunucu paketi

## GitHub Actions ile oluşturma

1. Bu depoda **Actions** sekmesini açın.
2. **Build Create SMP server pack** iş akışını seçin.
3. **Run workflow** düğmesine basın.
4. Tamamlanan çalıştırmayı açın ve **Artifacts** bölümünden CreateSMP-Server-Pack-v1.0.1.zip dosyasını indirin.

İş akışı, modpack-v1.0.1 sürümünü indirip SHA-256 değerini doğrular; istemciye özel modları ayıklar; sunucu yapılandırmalarını kopyalar ve NeoForge sunucu dosyalarını kurar.

Yerel Windows alternatifi: [prepare-server.bat](../tools/prepare-server.bat) ve [prepare-server.ps1](../tools/prepare-server.ps1).

## Teknik temel

- Minecraft: 1.21.1
- Java: 21
- NeoForge: 21.1.268
- Kaynak istemci modpack'i: GitHub Release modpack-v1.0.1
- Kaynak arşiv: 116 mod JAR'ı
- Sunucu için aday JAR'lar: 100
- Sunucudan çıkarılan istemciye özel JAR'lar: 16

NeoForge 21.1.268 seçimi, kaynak JAR metadata'sındaki en yüksek minimum NeoForge bağımlılığının (21.1.265) üzerindedir.

Logda sunucuyu durdurduğu doğrulanan WaterMedia ve McQoy da istemci tarafına ayrılmıştır. İstemci tarafı olarak ayrılan dosyaların tam listesi: [server-client-only.md](server-client-only.md).

## Sunucuyu başlatma

1. Sunucu paketini çıkarın.
2. 64-bit Java 21 kurulu olduğundan emin olun.
3. Sunucu klasöründe run.bat dosyasını bir kez çalıştırın.
4. Minecraft EULA metnini okuyun; kabul ediyorsanız eula.txt içindeki eula=false değerini elle eula=true yapın.
5. start-server.bat dosyasını çalıştırın; örnek server.properties dosyası otomatik kopyalanır.
6. Sunucu konsoluna `whitelist add OYUNCU_ADI` yazarak oyuncuları izin listesine ekleyin.

Başlangıç ayarları: whitelist açık, online-mode açık, varsayılan Java bağlantı portu TCP 25565. Simple Voice Chat kullanılıyorsa varsayılan UDP 24454 portunu da kontrol edin.

## İstemci modları

Sunucudan çıkarılan istemci modları oyuncuların kendi bilgisayarlarındaki modpack'te kalabilir. Kaynak istemci modpack'i değişmedi.

## Test ve hosting sınırı

v1.0.1 paketi ilk açılış logunda tespit edilen WaterMedia ve McQoy sorunlarını düzeltir. Kalan modlar için yeni bir dedicated-server açılış testi gerekir. İlk açılışta çökme olursa logs/latest.log ve crash report incelenmelidir.

GitHub depo, Release ve Actions artifacts dosyalarını saklar; GitHub Actions 7/24 Minecraft sunucusu değildir. Oyuncuların bağlanabilmesi için sürekli açık bir bilgisayar veya ayrı bir oyun sunucusu hosting hizmeti gerekir. İş akışı artifact'ı 14 gün saklanır.
