# Create SMP sunucu paketi

Windows kurulum aracı:
- [prepare-server.bat](../tools/prepare-server.bat)
- [prepare-server.ps1](../tools/prepare-server.ps1)
- [Kurulum aracı açıklaması](../tools/README.md)

## Teknik temel

- Minecraft: 1.21.1
- Java: 21
- NeoForge: 21.1.268
- Kaynak istemci modpack'i: GitHub Release modpack-v1.0.1
- Kaynak arşiv: 116 mod JAR'ı
- Sunucu için aday JAR'lar: 103
- Sunucudan çıkarılan istemciye özel JAR'lar: 13

NeoForge 21.1.268 seçimi, kaynak JAR metadata'sındaki en yüksek minimum NeoForge bağımlılığının (21.1.265) üzerindedir.

## Windows kurulumu

1. 64-bit Java 21 kurun.
2. Bu depoyu ZIP olarak indirip çıkarın veya tools klasöründeki iki dosyayı aynı klasöre indirin.
3. prepare-server.bat dosyasını çalıştırın.
4. Araç GitHub Release ZIP'ini indirecek, SHA-256 değerini doğrulayacak, istemciye özel modları ayıklayacak, yapılandırmaları kopyalayacak ve NeoForge sunucusunu kuracaktır.
5. Oluşan CreateSMP-Server-Pack klasöründe run.bat dosyasını bir kez çalıştırın.
6. Minecraft EULA metnini okuyun; kabul ediyorsanız eula.txt içindeki eula=false değerini elle eula=true yapın.
7. server.properties.example içindeki ayarları server.properties dosyasına uygulayın.
8. start-server.bat dosyasını kullanın.

## İstemci modları

Sunucudan çıkarılan istemci modları, oyuncuların kendi bilgisayarlarındaki modpack'te kalabilir. Kaynak istemci modpack'i değişmedi.

## Test ve hosting sınırı

Bu araç sunucu dosyalarını hazırlama ve NeoForge'u kurma adımlarını otomatikleştirir; gerçek bir dedicated-server açılış testi yapılmış değildir. İlk açılışta çökme olursa logs/latest.log ve crash report incelenmelidir.

GitHub depo ve Release dosyalarını saklar; GitHub Actions 7/24 Minecraft sunucusu değildir. Oyuncuların bağlanabilmesi için sürekli açık bir bilgisayar veya ayrı bir oyun sunucusu hosting hizmeti gerekir.
