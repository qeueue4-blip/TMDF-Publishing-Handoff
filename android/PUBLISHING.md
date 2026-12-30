# Google Play — new application

1. Create a new app in the publisher's Play Console. Package: `com.recoverycity.tmdf`, versionName 2.9.0, versionCode 41, targetSdk 36. Package availability is not yet checked in Play Console.
2. Enable Play App Signing and upload `TMDF-2.9.0-play-release.aab`. The included public certificate identifies the existing upload key. No private signing key or password is required for uploading this already signed AAB.
3. Keep the existing upload key registered for future owner-provided releases. Do not reset/replace it without agreement. Google Play's app-signing key can differ from this upload certificate.
4. Send the owner the SHA-1 and SHA-256 of the **Play app-signing certificate** from Play Console. The owner must register the appropriate fingerprints in the existing Firebase Android app and test Google sign-in using a Play-delivered installation. The upload certificate alone may not be sufficient.
5. Complete the store checklist, start with an internal test, and verify login, protocol save/load, export and notification behavior. Complete any testing/verification requirements shown for the publisher's account before requesting production access.

The APK is for testing outside Play. If the Play installation has a different app-signing certificate, an existing sideloaded installation may not update in place. Preserve/export any needed local data before deciding to uninstall.

No new Android build or current Play Console policy validation was performed for this handoff. Binary integrity and signature checks are documented in VERIFICATION.json.
