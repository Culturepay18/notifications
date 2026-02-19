# Notification Demo App

Sa a se yon aplikasyon Flutter ki demontre plizye tip notifikasyon sou ekran prensipal la.

## Sa aplikasyon an fe

- `Immediate Notification`: voye notifikasyon touswit.
- `Scheduled Notification`: voye notifikasyon 10 segonn apre klike.
- `Repeating Notification`: voye notifikasyon ki repete chak 15 minit.
- `Big Text Notification`: voye notifikasyon ak teks long.
- `Stop Repeating`: anile notifikasyon ki repete yo.

Chak bouton gen yon ti fraz eksplike fonksyon li anba bouton an.

## Bibliyotek ki rekomande pou rechech

- `flutter_local_notifications`: pou lokal notifications avanse (cross-platform).
- `firebase_messaging`: pou notifikasyon ki soti nan Firebase Cloud Messaging (FCM).

Nan vesyon kouran sa a, notifikasyon yo aplike ak `MethodChannel` + kod natif Android, sa ede le gen pwoblem koneksyon ak `pub.dev`.

## Kouri pwoje a

```bash
flutter pub get
flutter run
```

## Not sou FCM

Pou ajoute FCM net:

1. Kreye pwoje Firebase.
2. Ajoute `google-services.json` (Android) / `GoogleService-Info.plist` (iOS).
3. Inisyalize Firebase nan `main.dart`.
4. Itilize `firebase_messaging` pou resevwa mesaj remote yo.
