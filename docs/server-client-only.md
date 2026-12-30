# Sunucudan çıkarılan istemci modları

Bu 16 JAR, yalnızca oyuncunun oyun istemcisinde görsel, arayüz, ses veya performans işlevi sundukları için dedicated-server paketine alınmaz. Oyuncuların istemci modpack'inde kalırlar.

| Dosya | Neden sunucudan çıkarıldı |
|---|---|
| AmbientSounds_NEOFORGE_v6.3.11_mc1.21.1.jar | İstemci tarafı ortam sesleri |
| authme-neoforge-9.0.1+1.21.1.jar | İstemci oturum doğrulama arayüzü |
| createbetterfps-1.21.1-1.1.5.jar | Create render/FPS optimizasyonu |
| entityculling-neoforge-1.12.2-mc1.21.1.jar | Görünmeyen varlık/blokların çizimini atlama |
| ImmediatelyFast-NeoForge-1.6.15+1.21.1.jar | İstemci render performansı |
| iris-neoforge-1.8.14-beta.1+mc1.21.1.jar | Shader yükleyici |
| MouseTweaks-neoforge-mc1.21-2.26.1.jar | Fare/envanter kontrolü |
| ok_zoomer-neo-10.0.0-beta.13.jar | İstemci yakınlaştırma |
| simplemenu-1.21.1-2.4.jar | Ana menü düzenleme |
| SimpleRPC-4.1.4.jar | Discord Rich Presence |
| skinlayers3d-neoforge-1.11.4-mc1.21.1.jar | 3D oyuncu görünümü |
| sodium-extra-neoforge-0.9.5+mc1.21.1.jar | Sodium istemci ayarları |
| sodium-neoforge-0.8.13+mc1.21.1.jar | İstemci render motoru |

## Önemli

Bu ayrım dosya adları ve mod projelerinin yayımlanmış desteklenen ortam bilgileri temelinde yapılmıştır. Geriye kalan 100 JAR sunucu için adaydır; hepsinin dedicated-server üzerinde sorunsuz açıldığını kanıtlamaz. Gerçek uyumluluk ilk sunucu başlangıcında kontrol edilmeli, hata olursa latest.log ve crash report incelenmelidir.
| watermedia_youtube_plugin-2.1.2.jar | WATERMEDIA YouTube platform extension; client-side only. |
| watermedia-2.1.37.jar | WATERMedia mod explicitly refuses dedicated-server startup; keep it on client only. |
| mcqoy-0.4.1+neo-1.21.jar | Loads Minecraft client GUI Screen on a dedicated server; client-only. |
