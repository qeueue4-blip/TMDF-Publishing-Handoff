# iOS delivery status

`TMDF-2.9.0-iOS-unsigned.xcarchive.zip` is a successfully built **unsigned Xcode archive**, compiled with Xcode 27.3 / iPhoneOS 27.3 SDK, arm64, minimum iOS 15.0. It contains compiled application/frameworks and symbols, not the original Dart application source or a developer private key. Existing public Flutter framework interface headers may be present.

## Sign and export on the publisher’s Mac

1. Download and unzip the archive from Releases.
2. Sign into the publisher's paid Apple Developer account in Xcode Settings > Apple Accounts. Confirm the team can register `com.recoverycity.tmdf` and create the matching App Store Connect record. The publisher needs suitable signing/upload permissions.
3. Double-click `TMDF.xcarchive` to open it in Xcode Organizer, then use Distribute App > App Store Connect and select the publisher's team for distribution signing/validation. If Organizer requires explicit export options, use the included helper:

```sh
bash EXPORT_WITH_YOUR_TEAM.sh /path/to/TMDF.xcarchive APPLETEAMID
```

4. The helper exports locally; it does not submit for review. Upload the successfully signed IPA using Xcode/Transporter, test through TestFlight and complete the store checklist.

No paid-team export, distribution signing or App Store Connect validation was possible here because the publisher's account is not connected. The helper passed shell syntax validation; actual signing/export still needs verification on the publisher's Mac. If Xcode cannot re-sign/export the unsigned archive, send the owner the exact error so a team-configured build can be provided; do not ask for the source or account passwords by default.

Bundle ID: com.recoverycity.tmdf. Version: 2.9.0 (41).

The owner's free Personal Team profile is not suitable for App Store distribution. A publisher must register/confirm this App ID in their paid Apple Developer team, create the App Store Connect app record, and sign/validate the archive with their distribution certificate and provisioning profile. Do not upload an unsigned archive or a Personal Team IPA directly using Transporter.

The archive was newly compiled from the configuration previously installed and launched on the owner's device. This newly compiled unsigned archive has not itself been device-tested. This configuration has email/Google authentication and in-app research messages; Sign in with Apple and native remote push were disabled for free-team use. The publisher must assess applicable sign-in requirements before submission. If an additional login method, APNs support, changed bundle ID, or functional correction is required, ask the owner for an updated build rather than editing a compiled archive.

Account deletion backend deployment and full physical-device acceptance have not been confirmed. Device launch alone does not establish store readiness.
