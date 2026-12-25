// ignore_for_file: deprecated_member_use

// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Turkish (`tr`).
class AppLocalizationsTr extends AppLocalizations {
  AppLocalizationsTr([String locale = 'tr']) : super(locale);

  @override
  String get pathAlreadyClear =>
      'Bu okun yolu zaten açık. Başka bir oka dokun.';

  @override
  String get winTitle => '🎉 Süpersin!';

  @override
  String winBody(String level) {
    return '$level. bölümü tamamladın. Yeni maceraya hazır mısın?';
  }

  @override
  String get noLivesTitle => 'Bir mola verelim 💜';

  @override
  String get noLivesBody =>
      'Canların bitti. Ücretsiz yeniden başlat veya ödüllü reklamla +3 can kazan.';

  @override
  String get restart => 'Yeniden başlat';

  @override
  String get watchAd => 'Reklam izle +3';

  @override
  String get tapTarget => 'Tahtadaki hedef oka dokun';

  @override
  String get progressError => 'İlerleme okunamadı';

  @override
  String get musicDetail => 'Menü ve oyun müzikleri';

  @override
  String get effectsDetail => 'Ok hareketi ve kutlama sesleri';

  @override
  String get storageNotice =>
      'OKIVA • Fizosoft\nİlerleme ve yardım kartları bu cihazda saklanır. Reklam, satın alma ve Play Games henüz etkin değildir.';

  @override
  String get achievementFirst => 'İlk Adım';

  @override
  String get achievementFirstDetail => '1 bölüm tamamla';

  @override
  String get achievementWarmup => 'Isınma Turu';

  @override
  String get achievementWarmupDetail => '25 bölüm tamamla';

  @override
  String get achievementMaster => 'Ok Ustası';

  @override
  String get achievementMasterDetail => '100 bölüm tamamla';

  @override
  String get achievementPersistent => 'Azimli Oyuncu';

  @override
  String get achievementPersistentDetail => '250 bölüm tamamla';

  @override
  String get achievementFourHundred => 'Dört Yüz';

  @override
  String get achievementFourHundredDetail => '400 bölüm tamamla';

  @override
  String get achievementSixHundred => 'Altı Yüz';

  @override
  String get achievementSixHundredDetail => '600 bölüm tamamla';

  @override
  String get achievementMoves => 'Akıcı Hamleler';

  @override
  String get achievementMovesDetail => '500 başarılı ok hareketi yap';

  @override
  String get achievementHints => 'Meraklı Zihin';

  @override
  String get achievementHintsDetail => '10 ipucu kullan';

  @override
  String get allTiers => 'Tümü';

  @override
  String get tier1 => 'Başlangıç';

  @override
  String get tier2 => 'Kolay';

  @override
  String get tier3 => 'Orta';

  @override
  String get tier4 => 'Zor';

  @override
  String get tier5 => 'Uzman';

  @override
  String get play => 'Hadi oynayalım!';

  @override
  String get levels => 'Bölümler';

  @override
  String get achievements => 'Başarımlar';

  @override
  String get settings => 'Ayarlar';

  @override
  String get music => 'Müzik';

  @override
  String get effects => 'Efektler';

  @override
  String get theme => 'Görünüm';

  @override
  String get language => 'Dil';

  @override
  String get system => 'Sistem';

  @override
  String get light => 'Açık';

  @override
  String get dark => 'Koyu';

  @override
  String get subtitle => 'Bir dokunuş. Bin olasılık.';

  @override
  String get instructions => 'Yolu açık oka dokun!';

  @override
  String get level => 'Bölüm';

  @override
  String get remaining => 'KALAN OK';

  @override
  String get lives => 'CAN';

  @override
  String get hint => 'İpucu';

  @override
  String get eraser => 'Silgi';

  @override
  String get clear => 'Yol Aç';

  @override
  String get cancel => 'İptal';

  @override
  String get completed => 'bölüm tamamlandı';

  @override
  String get back => 'Geri';

  @override
  String get soundSettings => 'Ses ve görünüm';

  @override
  String get motion => 'Azaltılmış hareket';

  @override
  String get motionDetail => 'Animasyonları daha kısa tut';

  @override
  String levelCompleteTitle(String level) {
    return '$level. Bölüm Tamam';
  }

  @override
  String get nextLevel => 'Sonraki Bölüm';

  @override
  String get playAgain => 'Tekrar Oyna';

  @override
  String get mainMenu => 'Ana Menü';

  @override
  String get allLevelsComplete => 'Tüm Bölümler Tamamlandı';

  @override
  String get breakableTutorial =>
      'Çatlak taşa iki kez dokunarak kır ve yolu aç.';

  @override
  String get rotatingTutorial =>
      'Engellenmiş dönen oka dokunarak yönünü tersine çevir.';

  @override
  String get achievementStoneBreaker => 'Taş Kırıcı';

  @override
  String get achievementArrowTurner => 'Ok Yöneticisi';

  @override
  String get achievementCombo => 'Kombinasyon Ustası';

  @override
  String get claimReward => 'Ödülü al';

  @override
  String get rewardClaimed => 'Alındı';

  @override
  String get continueButton => 'Devam';

  @override
  String get howToPlay => 'Nasıl Oynanır';

  @override
  String get ruleBasic => 'Önü açık olan oka dokunarak tahtadan çıkar.';

  @override
  String get ruleFrozen => 'Donmuş oka bir kez dokunarak buzunu çöz.';

  @override
  String get ruleLinked =>
      'Zincirli ok, bağlı olduğu diğer ok kaldırılana kadar bekler.';

  @override
  String get ruleKey => 'Anahtar oku kaldırınca kilitli okun kilidi açılır.';

  @override
  String get ruleLocked =>
      'Kilitli ok, anahtar ok kaldırılmadan hareket edemez.';

  @override
  String get ruleStone => 'Sabit taşlar hareket etmez; yolu buna göre planla.';

  @override
  String get ruleBreakable => 'Çatlak taşa iki kez dokunarak kır ve yolu aç.';

  @override
  String get ruleRotate =>
      'Engellenen dönen oka dokunarak yönünü tersine çevir.';

  @override
  String get marketTitle => 'Market';

  @override
  String get marketInventory => 'Kartlarım';

  @override
  String get marketEarn => 'Kart kazan';

  @override
  String get marketRefill =>
      'Kartlar başarımlardan kazanılır. Otomatik süreli yenilenme yoktur.';

  @override
  String get marketUnavailable =>
      'Satın alma ve kart reklamları henüz etkin değil.';

  @override
  String get marketBuy => 'Satın al';

  @override
  String get analyticsConsentTitle => 'Kullanım analizi ve hata raporları';

  @override
  String get analyticsConsentDetail =>
      'Oyun başlangıçlarını, bölüm denemelerini, tamamlanan satın alımları, ödüllü reklam gösterimlerini, uygulama dilini, cihaz bölge kodunu ve teknik hata ayrıntılarını Firebase ile paylaş. OKIVA adını, e-postanı veya GPS konumunu göndermez. Bu tercihi istediğin zaman değiştirebilirsin.';
}
