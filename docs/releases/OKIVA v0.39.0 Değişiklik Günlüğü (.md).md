# OKIVA v0.39.0 - Değişiklik Günlüğü

**Temel sürüm:** v0.38.1  
**Proje:** OKIVA (`com.fizosoft.okiva`)  
**Durum:** Kaynak kod birleştirildi; Flutter derlemesi ve cihaz testleri henüz doğrulanmadı.

## Yeni
- **Bölümler** ve **Başarımlar** için ana menüden ayrı açılan ekranlar (`LevelsScreen`, `AchievementsScreen`).
- Başarım ödül kartlarında oyun temalı kupa ve onay simgeleri, renk geçişleri ve kazanılabilir ödüller için belirgin çerçeveler.
- `docs/development/SOURCE_CONTINUITY.md`: kaynak arşivi, kurtarma ve sürüm saklama yönergeleri.

## Değiştirildi
- İki sekmeli ilerleme ekranındaki `TabBar`/`TabBarView` kaldırıldı; ana menü iki ayrı ekrana yönlendirildi.
- Sürüm numarası `0.39.0+41` olarak güncellendi.
- `AGENTS.md` ve sürüm belgeleri güncellendi.

## Korundu
- Mevcut `ProgressRepository` ile bölüm ilerlemesi ve bölüm seçme davranışı.
- `AchievementRewards` ile başarım ilerlemesi ve ödül talep etme mantığı.
- **1.500 bölüm**, **30 dil**, mevcut Market ve oyun mekanikleri.

## Kontroller
- ZIP bütünlüğü: **başarılı**.
- 15 bölüm paketi ve 30 ARB yerelleştirme dosyasının varlığı: **doğrulandı**.
- Ana menüde iki ayrı ekran yönlendirmesi ve sekme görünümünün kaldırılması: **statik kontrol başarılı**.

## Açık doğrulamalar
- `flutter pub get`, `flutter gen-l10n`, `flutter analyze`, `flutter test`, `flutter build apk --debug`: **çalıştırılmadı** (Flutter SDK mevcut değil).
- Gerçek cihazda ekran geçişleri, bölüm açma ve ödül alma: **test edilmedi**.
- Android/iOS platform yapılandırması ve Google Play Billing sunucu doğrulaması: **yayın öncesi açık konular**.

## Kaynak bütünlüğü
- Tam kaynak paketi: `okiva_v0.39.0_fizosoft.zip`
- SHA-256: `42045ff45c054427dda7d26d671a40beabce3cb7935e2e1f9f586dd1686196dc`

> Not: ZIP ve sohbet bağlantıları kalıcı depo değildir. Sürümü özel bir Git deposunda veya OneDrive'da ayrıca saklayın.
