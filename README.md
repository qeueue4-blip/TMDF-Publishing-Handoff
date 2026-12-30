# TMDF 2.9.0 — publishing handoff (binaries only)

حزمة تسليم للنشر فقط، بدون السورس كود أو مفاتيح التوقيع الخاصة. ملفات التنزيل موجودة في **Releases**. هذا المستودع متاح للعامة؛ يمكن تنزيل الملفات بدون حساب أو دعوة. مستودع سورس التطبيق منفصل وخاص بالمالك.

This repository is separate from the owner's private source repository. It contains compiled delivery files and publisher instructions only. Do not request access to the source repository for upload-only work.

## Delivery status

- Android: existing signed 2.9.0 (41) AAB; package `com.recoverycity.tmdf`; target SDK 36. Signature and all signed entry digests verified. This is the original existing bundle, not a newly compiled or obfuscated release.
- APK: original Android installer, for functional testing, not the Google Play new-app upload artifact.
- iOS: see `ios/STATUS.md`. Requires the publisher's paid Apple Developer team, distribution signing and validation. No App Store-ready signed IPA is claimed.
- Store submission is not complete: listings, privacy/data disclosures, screenshots, review access, publisher account checks and functional acceptance remain required. Upload availability and store acceptance are not guaranteed.

## Downloads

Open [Releases](https://github.com/qeueue4-blip/TMDF-Publishing-Handoff/releases/tag/v2.9.0-handoff) and download the attached delivery files. Do not use GitHub's automatically generated **Source code** ZIP as an application installer.

## Publisher instructions

Read `android/PUBLISHING.md`, `ios/STATUS.md`, and `store/STORE_CHECKLIST.md` before submission. Keep app identifiers unchanged unless the owner approves and Firebase is reconfigured. Contact the owner for future builds; signing private keys stay with the owner.

Compiled apps contain resources and can be inspected or reverse engineered. This handoff avoids sharing the original source; it does not provide copy prevention.
