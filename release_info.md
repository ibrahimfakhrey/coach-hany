# Release Configuration Info

**App Bundle (.aab)**
- Location: `build/app/outputs/bundle/release/app-release.aab`
- Size: ~45MB
- Use this file for Google Play Console upload.

**Signing Credentials**
(These are saved in `android/key.properties` but keep this backup!)
- **Keystore File:** `android/upload-keystore.jks`
- **Key Alias:** `upload`
- **Store Password:** `coachHany2024`
- **Key Password:** `coachHany2024`

**Firebase Config**
- `google-services.json`: Updated with new SHA-1.
- SHA-1 Fingerprint (Upload Key): `21:DA:8F:79:F7:26:70:E2:CC:73:AC:B9:05:4C:0E:B7:6C:8A:22:27`

**Permissions Added**
- `POST_NOTIFICATIONS` (Android 13+)
- `INTERNET`
- `RECEIVE_BOOT_COMPLETED`
- `VIBRATE`
- `WAKE_LOCK`

**Next Steps**
1. Upload the `.aab` file to a **Closed Testing** or **Production** track in Google Play Console.
2. If this is a new app, complete the "Dashboard" setup (Privacy Policy, Content Rating, etc.).
