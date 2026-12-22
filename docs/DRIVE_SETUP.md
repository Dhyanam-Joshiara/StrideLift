# Google Drive backup setup

Done once by whoever publishes the app. People who install it only tap "Connect Google Drive". It is free and needs no card.

1. Open <https://console.cloud.google.com>, create a project named `StrideLift`.
2. Go to **APIs & Services > Library**, find **Google Drive API** and press **Enable**.
3. Go to **Google Auth Platform** and press **Get started**. App name `StrideLift`, your email as support and contact, audience **External**.
4. Under **Data access**, add the scope `https://www.googleapis.com/auth/drive.appdata`. It only reaches the app's own hidden folder.
5. Under **Clients**, press **Create client**, type **Android**:
   - Package name: `com.stridelift.app`
   - SHA-1: the fingerprint of the key that signs the APK
6. Under **Audience**, press **Publish app** so that anyone can connect, not only test users.

There is nothing to copy back into the code. Google recognises the app by its package name and signing key.

Get the fingerprint with:

```
keytool -list -v -keystore stridelift-release.jks
```

If an APK is signed with another key, Drive backup says Google refused access. Everything else keeps working. Google Play signs with its own key, so a Play release needs a second Android client with the SHA-1 shown in Play Console.
