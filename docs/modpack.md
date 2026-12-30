# Create SMP modpack envanteri

Bu belge, 30 Aralık 2026 tarihinde incelenen `createsmp.zip` dosyasına dayanır.

## Doğrulanan bilgiler

- ZIP boyutu: 458.200.093 bayt (yaklaşık 437 MiB).
- Arşivdeki gerçek dosya sayısı: 439.
- `mods/` altında 116 adet `.jar` mod dosyası bulundu.
- Mod JAR'larının toplam açılmış boyutu yaklaşık 451,4 MiB.
- Arşiv yapısında `config/`, `mods/`, `resourcepacks/`, `shaderpacks/` ve `options.txt` bulunuyor.
- Mod dosya adları Minecraft 1.21.1 ve NeoForge sürümünü işaret ediyor.

## Önemli not

Bu arşiv bir istemci profili/modpack klasörü görünümündedir. `options.txt`, `shaderpacks/` ve Sodium/Iris gibi istemci tarafı bileşenleri bulunması nedeniyle, arşivin tamamı sunucunun `mods/` klasörüne kopyalanmamalıdır. Her modun sunucu tarafıyla uyumluluğu ayrı ayrı kontrol edilmelidir.

Bu envanter tek başına modların kesin uyumluluk listesini, NeoForge'un tam build numarasını veya çalışır bir sunucu paketini doğrulamaz. Bunlar sunucu paketi hazırlanırken ayrıca doğrulanmalıdır.

## Önerilen dağıtım

Paketin kendisini normal Git geçmişine eklemek yerine GitHub Releases bölümüne tek bir ZIP varlığı olarak yükleyin. Dosya 437 MiB olduğundan GitHub'ın normal depo için 100 MiB tek dosya sınırını aşar; ancak GitHub Release varlıkları için dosya başına 2 GiB sınırının altındadır.

Oyunculara verilecek indirme bağlantısını bir Release yayımlandıktan sonra bu depodaki ana README'ye ekleyin.
