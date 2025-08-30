## Meteor Uyarı (Weather Notification)

Flutter mobil uygulaması ve Node.js tabanlı bir bildirim servisini birlikte barındıran bir projedir. Amaç: seçtiğin şehir için hava durumu bilgisini RapidAPI üzerinden çekmek ve Firebase Cloud Messaging (FCM) ile kullanıcının cihazına periyodik bildirim göndermek.

### Proje Yapısı
- `weather_homework/weather_homework`: Flutter mobil uygulaması (Android, iOS, Web, Desktop hedefleri mevcut)
- `wheater-notification`: Node.js/Express bildirim ve zamanlayıcı servisi

### Kullanılan Teknolojiler ve Teknikler
- **Flutter (Dart)**: Çoklu platform mobil uygulama
- **Dio**: HTTP istemcisi (Flutter)
- **Firebase Cloud Messaging (FCM)**: Push bildirimleri
- **Node.js & Express**: REST API ve servis uçları
- **MongoDB & Mongoose**: Kullanıcı, token ve bildirim verileri
- **node-cron**: Zamanlanmış görevler (dakikada bir bildirim kontrolü)
- **RapidAPI / WeatherAPI**: Hava durumu verisi

---

## Hızlı Başlangıç

### 1) Gereksinimler
- Flutter SDK (stable), Android Studio/Xcode (hedef platforma göre), cihaz/emülatör
- Node.js 18+ ve npm
- Bir Firebase projesi (FCM etkin)
- MongoDB bağlantısı (Atlas veya kendi sunucun)
- RapidAPI "WeatherAPI" anahtarı

### 2) Backend (wheater-notification) Kurulum
1. Dizine gir:
   - `cd wheater-notification`
2. Bağımlılıkları yükle:
   - `npm install`
3. Ortam değişkenlerini hazırla (örnek):
```
# .env içerik örneği (dosyayı sen oluşturup değerleri doldur)
PORT=3000
MONGODB_URI=Your_MongoDB_Connection_String
RAPIDAPI_KEY=Your_Api_Key
RAPIDAPI_HOST=weatherapi-com.p.rapidapi.com
# Servis hesabı dosya yolu (JSON)
FIREBASE_SERVICE_ACCOUNT_PATH=./service-account-key.json
```
4. Servisi başlat:
   - `node index.js`

Notlar:
- `index.js` dosyası aşağıdaki uç noktaları sağlar:
  - `POST /send-notification` body: `{ city, token }`
  - `POST /setUserCurrentLocation` body: `{ location, token }`
  - `POST /setNotificationTime` body: `{ token, notificationTime }` (HH:mm)
- Zamanlayıcı her dakika çalışır ve `notificationTime` eşleşen kullanıcılara hava durumunu getirip bildirim gönderir.

### 3) Mobil (Flutter) Kurulum
1. Dizine gir:
   - `cd weather_homework/weather_homework`
2. Bağımlılıkları yükle:
   - `flutter pub get`
3. Backend IP adresini ayarla:
   - `lib/product/app_constant.dart` içindeki `ipAddress` değerini kendi sunucunun IP’si veya `localhost` tünel adresin ile değiştir.
4. Firebase konfig dosyaları (gerekliyse):
   - Android: `android/app/google-services.json`
   - iOS: `ios/Runner/GoogleService-Info.plist`
5. Çalıştır:
   - Android: `flutter run -d android`
   - iOS (macOS üzerinde): `flutter run -d ios`
   - Web: `flutter run -d chrome`

### 4) Kullanım Akışı (Örnek)
1. Mobil uygulama FCM token’ını alır.
2. Kullanıcı şehir/konum bilgisini seçer ve uygulama backend’e `setUserCurrentLocation` ile token+lokasyon gönderir.
3. Kullanıcı bildirim saatini belirler ve `setNotificationTime` ile backend’e kaydeder.
4. Zaman geldiğinde servis hava durumunu RapidAPI’den çeker ve FCM ile bildirim yollar.

---

## Yapılandırma ve Güvenlik
- API anahtarlarını ve bağlantı dizelerini ortam değişkenlerinde sakla. Gerekirse `service-account-key.json` gibi dosyaların yolunu ENV ile ver.
- Flutter tarafında gizli anahtar tutma; istekleri backend üzerinden geçirmeyi tercih et.
- Firebase API key’lerini Google Console’da kısıtla (bundle id/package name, SHA-1, domain). Gerekli durumlarda anahtarları rotate et.

---

## Sorun Giderme
- Android build sorunları: `flutter clean && flutter pub get` ve Android SDK/NDK güncel olduğundan emin ol.
- iOS build sorunları: `cd ios && pod install` (Xcode ve CocoaPods yüklü olmalı), sonra `flutter run`.
- Backend bağlantı hataları: `PORT`, `ipAddress`, `MONGODB_URI` ve ağ erişimini kontrol et.

---

## Lisans
Bu depoda aksi belirtilmedikçe proje dosyaları yazarın lisansı altındadır.


