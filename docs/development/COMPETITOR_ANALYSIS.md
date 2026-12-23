# OKIVA rakip analizi ve mekanik yol haritası

Bu notlar Google Play mağaza açıklamalarındaki geliştirici beyanlarına dayanır; bağımsız oynanış testleri değildir.

| Oyun | Mağaza açıklamasındaki mekanikler | OKIVA için çıkarım |
|---|---|---|
| Arrow Escape - Tap Away Logic | Buz (iki dokunuş), anahtar/kilit, dönen ok, hamle sayacı bombası | Önce anahtar/kilit, sonra buz; zaman baskısını zorunlu yapma |
| Arrow Tap Away: Block Puzzle | Döner dişliler, buz, kilit, beton blok, çekiç/karıştırma | Sabit engel ve yön dönüşü daha ileri kademeye uygun |
| Arrow Maze: Escape Puzzle Game | Taş, kapı, bağlı oklar, şekil bulmacaları | Bağlı oklar ve kapılar özel bölüm serilerine uygun |
| Arrow Out (ProVision) | Easy/Normal/Hard/Brutal, can farkları ve isteğe bağlı süre | OKIVA'da 5 kademe ama süre sınırı yok; 7 can modeli korunur |
| Tap Away: Arrow Puzzle Game | Dört kademe, farklı tahta boyutları, günlük görevler | Bölüm filtresi ve kademeli tahta büyümesi |

Kaynaklar:
- https://play.google.com/store/search?q=Arrow%20Escape%20Tap%20Away%20Logic&c=apps
- https://play.google.com/store/search?q=Arrow%20Tap%20Away%20Block%20Puzzle&c=apps
- https://play.google.com/store/search?q=Arrow%20Maze%20Escape%20Puzzle%20Game&c=apps
- https://play.google.com/store/search?q=Arrow%20Out%20ProVision&c=apps
- https://play.google.com/store/search?q=Tap%20Away%20Arrow%20Puzzle%20Game&c=apps

## Önerilen uygulama sırası
1. **Anahtar/kilit** (v0.11'de eklendi): Anahtar ok kalkınca kilit açılır; geometrik yol kontrolü sürer. Çözücüde anahtarın çıkabildiği doğrulanır.
2. **Donmuş ok**: İlk dokunuş buzu kırar, ikinci geçerli dokunuş oku hareket ettirir. Can kaybı olmamalı; görsel/işitsel geri bildirim şart. Yardım kartlarıyla etkileşim ayrıca test edilmeli.
3. **Bağlı oklar**: A ve B birbirine bağlı; ikisi de geometrik olarak serbest olmadan hareket etmez. Döngü/kilitlenme riskine karşı ters üretim ve çözüm simülasyonu gerekir.
4. **Sabit engel/hasarlı tahta**: Çıkış koridorunu engelleyen taşlar; yol hesaplamasında hücre değil çizgisel kesişim kullanılmalı.
5. **Yön değiştiren ok**: Hamle sonrası yön değiştirme; duruma bağlı çözücü, geri alma ve erişilebilir animasyon gerektirir.

### Zorluk önerisi
- 1 Başlangıç: açık seçenekler, mekanik yok.
- 2 Kolay: kısa bağımlılık zincirleri.
- 3 Orta: anahtar/kilit, az sayıda açık hamle.
- 4 Zor: buz veya bağlı ok; 2-3 hamle ileri planlama.
- 5 Uzman: birden çok mekanik ve kontrollü çözüm derinliği.

**Not:** Statik puan tek başına oyuncu zorluğunu ölçmez. Başarı oranı, hata sayısı, bölüm başına süre (süre limiti olmadan) ve yardım kullanımına göre yeniden kalibre edilmeli.
