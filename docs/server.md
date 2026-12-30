# Create SMP sunucu hazırlığı

## Mevcut durum

Henüz doğrulanmış/çalıştırılabilir bir NeoForge sunucu paketi bu depoda bulunmuyor. İncelenen `createsmp.zip`, istemci modpack klasörü içeriyor; sunucu dosyası olarak kabul edilmemelidir.

## Yapılacak işler

1. Minecraft 1.21.1 için kullanılacak NeoForge sunucu build numarasını belirlemek.
2. Modların her birini istemci, sunucu veya iki taraflı olarak sınıflandırmak.
3. Sunucuya uygun modları ve gerekli bağımlılıklarını belirlemek; istemciye özel modları sunucu listesinden çıkarmak.
4. `config/` dosyalarını kontrol edip sunucu yapılandırmalarını hazırlamak.
5. Sunucuyu ayrı bir makinede/hosting ortamında başlatıp test etmek.
6. Oyuncular için aynı sürümlerle bir istemci modpack'i yayımlamak.

## GitHub sınırı

GitHub Actions iş akışları otomasyon/test ve paketleme için kullanılabilir; ancak GitHub-hosted bir iş en fazla 6 saat çalışır. Bu nedenle Actions, 7/24 Minecraft sunucusu olarak kullanılamaz. Oyuncuların bağlanabilmesi için Minecraft sürecini çalıştıran ayrı ve sürekli açık bir hosting/makine gerekir.

## Gizlilik

Gerçek sunucu IP'si, SSH özel anahtarı, erişim token'ı, parola veya gizli dosyalar bu depoya commit edilmemelidir.
