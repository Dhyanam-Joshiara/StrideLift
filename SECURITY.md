# Security

## Which version is safe

Only the [newest version](https://github.com/Dhyanam-Joshiara/StrideLift/releases/latest) gets fixes. The app offers updates by itself.

Download StrideLift only from the releases of this repository. The app accepts an update only if it carries the same signature as the one you have.

## Report a problem in private

Please do **not** open a public issue for a security problem. Use [Report a vulnerability](https://github.com/Dhyanam-Joshiara/StrideLift/security/advisories/new) instead. Only the owner can read it.

Tell us what you did, what happened, what you expected, and the version from Settings. Leave out personal data of other people.

## Good to know before you report

- **Data stays on the phone.** Only what you choose leaves it: your own Google Drive backup, Friends, barcode lookups, map pictures and the check for updates. The [guides](docs/README.md) say what is sent.
- **The Firebase key in `lib/social_config.dart` is public on purpose.** It only names the project. The [database rules](firebase/firestore.rules) protect the data, and they have [their own tests](firebase/test/rules.test.js). A way around the rules is exactly what we want to hear about.
- **Backup files have no password.** Anyone who can open the files on your phone can read them. This is described in [Backups](docs/BACKUPS.md).
- **Friends numbers come from each phone,** so someone can send a wrong value about themselves. The rules only refuse impossible ones.
