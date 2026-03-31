# eSahyogi Mobile App

Standalone Flutter Android app for the eSahyogi complaint portal. This project lives outside the website folder so the current web app stays untouched.

## What is included

- Android-first Flutter scaffold
- Dashboard wired to `GET /api/stats/`
- Complaint submission form wired to `POST /api/complaints/`
- Complaint tracking screen wired to `GET /api/complaints/?tracking_id=...`
- Configurable backend base URL for emulator, local device, or deployed API

## Default API base URL

The app uses:

`http://10.0.2.2:5000`

This is the correct localhost alias for the Android emulator when your Flask app is running on the same machine.

## Run locally

```bash
cd d:\e sahyogi\finl\EsFinl\esahyogi_mobile_app
flutter pub get
flutter run
```

## Use another backend URL

```bash
flutter run --dart-define=ESAHYOGI_API_BASE_URL=http://192.168.1.20:5000
```

Use your machine IP for a real Android device on the same Wi-Fi network.

## Next upgrades you can add

- Attachment upload with a picker package
- Login / admin flows
- Local language switching
- Push notifications for complaint updates
