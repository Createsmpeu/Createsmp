# Create SMP

Create SMP projesinin modpack ve sunucu kurulum dosyaları.

> **Önemli:** GitHub deposu dosyaları saklar ve dağıtır. GitHub Pages veya GitHub Actions, oyuncuların bağlanacağı kalıcı Minecraft sunucusu değildir; GitHub-hosted Actions işleri en fazla 6 saat çalışır.

## Modpack bilgileri

| Alan | Bilgi |
|---|---|
| Minecraft | 1.21.1 |
| Mod yükleyici | NeoForge |
| Mod sayısı | 116 adet JAR |
| İncelenen ZIP boyutu | 458.200.093 bayt (yaklaşık 437 MiB) |

Modpack'in teknik envanteri: [docs/modpack.md](docs/modpack.md)

## İndirme

Modpack'in indirilebilir sürümü yayımlandığında [Releases](https://github.com/Createsmpeu/Createsmp/releases) bölümünde bulunacak.

**Not:** 437 MiB boyutundaki ZIP'i normal Git dosyası olarak depoya koymayın. GitHub normal depolarda 100 MiB üzerindeki tek dosyaları engeller. Bu boyuttaki paket, GitHub Release varlığı olarak yayımlanabilir (tek varlık 2 GiB altında olmalıdır). Yayınlama adımları için [docs/release.md](docs/release.md) dosyasına bakın.

## Sunucu

İstemci modpack'i doğrudan sunucuya kopyalanıp çalıştırılmaya hazır bir sunucu paketi değildir. Sunucuya uygun modların ayrılması, NeoForge sunucu dosyalarının kurulması ve yapılandırmaların kontrol edilmesi gerekir.

Hazırlık notları: [docs/server.md](docs/server.md)

## Depo yapısı

- `docs/` — modpack, sunucu ve yayınlama belgeleri
- `server/` — sunucu paketi hazırlandığında sunucuya özel dosyalar
- `modpack/` — dağıtım paketi/manifest bilgileri

## Katkı ve güvenlik

Sunucu IP adresi, erişim anahtarları, parolalar veya kişisel bilgiler depoya yüklenmemelidir.
