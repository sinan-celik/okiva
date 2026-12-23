# OKIVA v0.29.0 | Senior Engineering Review

## Kapsam ve yöntem
Kaynak kodu statik inceleme: oyun durumu, yardım kartları, ödül defteri, UI, reklam/Play Games yapılandırması, veri katmanı, testler. Flutter/Dart SDK ortamda yok; derleme, widget ve cihaz testleri **çalıştırılmadı**. Kod düzeltmeleri derlenmiş kabul edilmemeli.

## Bulgular ve durum
| Öncelik | Bulgular | Durum |
|---|---|---|
| High | Aynı anda iki ödül talebi eski claimed listesiyle yarışabilir | Aynı isolate için `_claimInProgress` kilidi eklendi |
| High | Birden fazla `HelpInventory` örneği eski kart bakiyesini harcayabilir | Kalıcı bakiye tekrar okunuyor; kart başına isolate kilidi ve regresyon testleri eklendi |
| High | `SharedPreferences` çoklu süreç/cihaz senkronizasyonu ve atomik transaction sağlamaz | Açık: üretim ekonomisi için kalıcı işlem defteri/transactional store (ör. SQLite) önerilir |
| High | Reklam ödülü ve satın alma hakları uçtan uca gerçek cihaz/mağaza ile doğrulanmadı | Açık, yayın engeli |
| Medium | `GameScreen` oyun kuralları, ses, reklam, kayıt ve animasyonu birlikte yönetiyor | Açık: küçük controller/service ayrımları, büyük rewrite yok (KISS/YAGNI) |
| Medium | `ProgressScreen` ödül satırları ve tüm başarımları tek widget içinde üretiyor | Açık: liste bölme ve widget testleri |
| Medium | 30 dilde çeviri metin taşması/RTL ve native review yok | Açık: ekran görüntüsü testleri |
| Medium | Reward UI `ValueNotifier` yalnızca aynı isolate içinde yeniler | Açık: uygulama yeniden açılışında kalıcı kayıt zaten okunuyor; çapraz cihaz yok |
| Medium | 1000 bölüm için Dart çözücüyle tam regresyon testi ve profile ölçümü yok | Açık: test matrisi ve profiling |
| Low | Bazı modüllerde mutable UI state ve string tabanlı depolama anahtarları var | Açık: typed keys ve kapsüllenmiş repository |

## SDLC çıkış kapıları
1. `flutter pub get && flutter gen-l10n && dart format lib test && flutter analyze && flutter test`.
2. Reward: çift tıklama, aynı anda kart kullanma, uygulamayı kapatıp açma, farklı bölümden geri dönme; alt sınır 0, üst sınır 999.
3. 1000 bölüm için solver smoke/regresyon, 30 locale smoke, RTL ve küçük ekranlar.
4. AdMob resmi test ID ile ödül yalnızca SDK callback sonrasında; Play Games test hesabı, Play Console başarımları; release'te admin kapalı.
5. Android profile build: frame timing, memory, jank, cold start; sonra gerekiyorsa Flame kararını yeniden değerlendir.

## Tasarım ilkeleri
KISS: tek ödül defteri, ekstra state management paketi yok. YAGNI: Flame ve backend henüz eklenmedi. DRY: ödül kuralları tek `milestones` listesinde. SOLID: platform gateway'leri soyutlama sınırında tut; `GameScreen` bölünmesi sonraki küçük refactor. Test piramidi: unit -> widget -> cihaz smoke.
