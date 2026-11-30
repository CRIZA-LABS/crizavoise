<div align="center">
  <picture>
    <source media="(prefers-color-scheme: dark)" srcset="assets/brand/lockup-dark.png" />
    <img src="assets/brand/lockup-light.png" alt="CrizaVoise logo" height="64" />
  </picture>

  <h1>CrizaVoise: free, open-source billing and invoicing software for PC</h1>

  <p><strong>Offline GST billing, invoices, stock and GST returns for small businesses on Windows, Linux and macOS. Keyboard-first, no subscription.</strong><br/>
  Made by <a href="https://criza.dev">Criza Labs</a>.</p>

  <p>
    <a href="https://github.com/CRIZA-LABS/crizavoise/releases/latest"><img alt="Latest release" src="https://img.shields.io/github/v/release/CRIZA-LABS/crizavoise?label=download" /></a>
    <a href="LICENSE"><img alt="License: AGPL-3.0" src="https://img.shields.io/badge/license-AGPL--3.0-c0392b" /></a>
    <img alt="Platforms: Windows, Linux, macOS" src="https://img.shields.io/badge/platforms-Windows%20%7C%20Linux%20%7C%20macOS-1f2933" />
    <img alt="Works offline" src="https://img.shields.io/badge/works-offline-2e7d32" />
    <img alt="Built with Flutter" src="https://img.shields.io/badge/built%20with-Flutter-1f2933" />
  </p>

  <p><a href="https://voise.criza.dev"><strong>Website</strong></a> · <a href="https://voise.criza.dev/download/"><strong>Download</strong></a> · <a href="#features">Features</a> · <a href="#keyboard-shortcuts">Keyboard</a> · <a href="#screenshots">Screenshots</a> · <a href="#faq">FAQ</a> · <a href="CONTRIBUTING.md">Contribute</a></p>
</div>

---

**CrizaVoise** is a free, open-source desktop app for billing and invoicing. Shops, traders, freelancers and small businesses use it to make GST invoices, quotations and receipts, bill fast at the counter with the keyboard or a barcode scanner, print A4 or thermal receipts, track payments, stock and suppliers, and prepare GSTR-1 and GSTR-3B data for the GST portal. It works offline and keeps your data on your own computer. There is no subscription, trial or sign-up. CrizaVoise is made by [Criza Labs](https://criza.dev) and released under the GNU AGPL-3.0.

> **Free to use, open to read and change.** Changes you share or run as a service must stay open under the [AGPL-3.0](LICENSE), keep [NOTICE](NOTICE) and show **"Based on CrizaVoise by Criza Labs (https://criza.dev)"**. Building a closed product or online service on it? Get a [commercial licence](COMMERCIAL-LICENSE.md).

## At a glance

| | |
|---|---|
| What it is | Billing, invoicing, stock and GST software for a desktop or laptop PC |
| Price | Free: no trial, no subscription, no ads. Optional paid add-ons |
| Platforms | Windows 10 / 11, Ubuntu / Debian (.deb), any Linux (AppImage), macOS |
| Internet | Not needed to bill. See [Privacy and internet use](#privacy-and-internet-use) |
| Data | A local SQLite database on your PC, with backup and restore |
| Languages | English, Hindi, Gujarati, Spanish, French, Nepali, Chinese, Tibetan |
| GST | GSTIN, HSN/SAC, per-item or overall tax, UPI QR, GSTR-1 and GSTR-3B reports, GSTR-1 JSON for the portal |
| Licence | GNU AGPL-3.0 (free to use in any business); [commercial licence](COMMERCIAL-LICENSE.md) for closed products and hosted services |
| Made by | [Criza Labs](https://criza.dev), Gujarat, India |
| Latest version | [GitHub Releases](https://github.com/CRIZA-LABS/crizavoise/releases/latest) · [changelog](CHANGELOG.md) |

## Download
Get the latest version from **[voise.criza.dev/download](https://voise.criza.dev/download/)** or **[GitHub Releases](https://github.com/CRIZA-LABS/crizavoise/releases/latest)**:

| Platform | File |
|---|---|
| Windows 10 / 11 | `CrizaVoise-Setup-<version>.exe` |
| Ubuntu / Debian | `.deb` for Ubuntu 22.04 or 24.04 |
| Any Linux | AppImage |
| macOS | `crizavoise-<version>-macos.dmg` |

The installers are not code-signed yet. On Windows, choose **More info → Run anyway**. On macOS, open **System Settings → Privacy & Security** and click **Open Anyway**. Each release lists SHA-256 checksums.

## Who it's for
- **Retail shops, kirana and hardware stores** that need fast counter billing, barcodes and thermal receipts.
- **Small businesses and traders in India** that need GST invoices and GST return data.
- **Freelancers and service businesses** that send quotations and invoices as PDFs.
- **Anyone who wants billing software without a subscription** and without giving their data to a cloud service.
- **Developers** who want a Flutter desktop codebase to learn from or build on.

## Features

**Fast, keyboard-first billing**
- One key opens each screen (N new invoice, B quick bill, I invoices, C customers, P products, R reports) and arrow keys move through every list; Enter opens a row.
- On a bill: type a product name, quick code or barcode and press Enter; the cursor comes back to the search box for the next item. Pick lines with the arrow keys, change quantity with + and −, type it with Enter, remove with Delete.
- F3 picks the customer, Ctrl+S saves, Ctrl+D saves a draft, Ctrl+I shows an item's prices and past sales while you bargain.
- Key hints (K): every button shows its key, so staff learn them in a day.
- Quick bill for walk-in customers, product photos and voice typing.

**GST and returns**
- GSTIN, HSN/SAC, per-item or overall tax, tax-inclusive prices and a UPI QR code on the bill.
- Reports > GST returns: the GSTR-3B summary and the GSTR-1 sections (B2B, B2C, credit/debit notes, HSN summary, documents issued), CSV export and a GSTR-1 JSON file for the portal's offline upload.
- Custom invoice numbers with an audit trail.

**Documents and printing**
- PDF invoices, quotations, receipts and credit/debit notes, with your logo, signature and watermark.
- A4 PDF and ESC/POS thermal receipts.

**Barcodes and stock**
- A barcode field on every product; scan at the counter with any USB or Bluetooth scanner.
- Stock, purchase bills, suppliers, returns and low-stock alerts.

**Getting paid**
- Share bills on WhatsApp, send payment reminders, record payments and refunds, and see receivables and profit in Reports.

**Add-ons (optional, paid)**
- **WhatsApp Link**: link your WhatsApp once with a QR code, then bills go straight to the customer's chat.
- **Barcode Labels**: print barcode and price labels on A4 sheets or a label-roll printer.
- A free 7-day trial key from [voise.criza.dev/add-ons](https://voise.criza.dev/add-ons/). The app itself never needs a key.

**Team, access and languages**
- Multiple companies, admin and standard users, PIN sign-in, recovery codes and a session timeout.
- 8 languages including Hindi and Gujarati, read-aloud, a large number pad, reduce motion, screen-reader labels and light and dark themes.

## Keyboard shortcuts

| Key | What it does |
|---|---|
| N, B, I, Q, C, P, U, L, R, S, A | Open New invoice, Quick bill, Invoices, Quotations, Customers, Products, Purchase bills, Suppliers, Reports, Settings, Add-ons |
| K | Show or hide the key on every button |
| ? or F1 | List every key |
| Ctrl+K or / | Search items, customers and bills from anywhere |
| ↑ ↓, Enter, ← → | Move through a list, open a row, change page |
| Ctrl+F / Ctrl+N | Jump to the screen's search box / add a new record |
| F3 | Pick the customer on a bill |
| ↑ ↓, + −, Enter, Delete | On a bill: pick a line, change, type or remove its quantity |
| Ctrl+S / Ctrl+D | Save the bill / save it as a draft |
| Ctrl+O / Ctrl+P / Ctrl+W | Preview / print / send the saved bill on WhatsApp |
| Ctrl+M | Add a custom item |
| Ctrl+I | Item info: prices, margin, stock, last prices to this customer |
| Esc | Leave a box, then go back |

Single keys never act while you type in a box.

## Screenshots
| Dashboard | Dashboard (dark) |
|---|---|
| ![CrizaVoise dashboard with quick actions, sales and stock alerts](docs/screenshots/dashboard_light.png) | ![CrizaVoise dashboard in the dark theme](docs/screenshots/dashboard_dark.png) |
| **New invoice: lines picked with the keyboard** | **Key hints: every button shows its key** |
| ![A new GST invoice with two lines and quantity boxes](docs/screenshots/new_invoice_light.png) | ![The new invoice screen with keyboard key hints](docs/screenshots/key_hints_light.png) |
| **Invoices** | **GST returns (GSTR-1 and GSTR-3B)** |
| ![The invoice list with payment status and actions](docs/screenshots/invoices_light.png) | ![GST returns report with GSTR-3B summary and GSTR-1 sections](docs/screenshots/gst_returns_light.png) |
| **Products and stock (dark)** | **Reports (dark)** |
| ![Product list with stock levels in the dark theme](docs/screenshots/products_dark.png) | ![Revenue report with billed, collected and profit](docs/screenshots/reports_dark.png) |
| **Add-ons** | **First run: create your account** |
| ![Add-ons screen with WhatsApp Link, Barcode Labels and custom work](docs/screenshots/addons_light.png) | ![Create account screen](docs/screenshots/create_account_light.png) |

Regenerate them with `SCREENSHOTS=1 flutter test test/screenshots/app_screenshots_test.dart` (written to `build/screenshots`).

## FAQ

### What is CrizaVoise?
CrizaVoise is a free, open-source billing and invoicing app for Windows, Linux and macOS. It makes GST invoices, quotations, receipts and credit/debit notes, prints A4 and thermal receipts, tracks customers, products, stock, payments and suppliers, and prepares GSTR-1 and GSTR-3B data. It is made by Criza Labs (https://criza.dev).

### Is CrizaVoise really free?
Yes. The app has no price, trial, subscription, licence key or ads, and the code is open source under the GNU AGPL-3.0, so any business can use it for free. Two optional add-ons (WhatsApp Link and Barcode Labels) are paid extras; you never need them.

### What is the best free billing software for a PC in India?
For an offline, GST-ready app with no subscription, CrizaVoise is a strong choice: it runs on Windows, Linux and macOS, keeps data on your PC, prints thermal receipts, scans barcodes and exports GSTR-1. Compare it with the features your shop needs; it is free to try with no sign-up.

### Does CrizaVoise work without the internet?
Yes. Billing, printing, stock and reports work fully offline. It only goes online for a few optional things listed under [Privacy and internet use](#privacy-and-internet-use).

### Can I bill with only the keyboard?
Yes. Every screen has a single key, arrow keys move through lists and bill lines, Enter opens or adds, and Ctrl shortcuts save, print and send. Press K to see the key on every button, or ? for the full list.

### Can I make GST invoices and file GST returns with it?
CrizaVoise makes GST invoices with GSTIN, HSN/SAC and tax, and its GST returns report shows the GSTR-3B summary and GSTR-1 sections and saves a GSTR-1 JSON file to upload on the portal. Uploading does not file anything: check the tables on the portal or with your accountant before filing.

### Does it work with a barcode scanner?
Yes. Save each product's barcode, then scan with any USB or Bluetooth scanner that types like a keyboard: the product is added to the bill. The Barcode Labels add-on prints barcode stickers.

### Can it send invoices on WhatsApp?
Yes. Share on WhatsApp saves the PDF and opens the customer's chat with a ready message. With the WhatsApp Link add-on, bills are sent straight to the customer's chat from the bill, the invoice list or its details.

### Does it print on thermal receipt printers?
Yes. It prints on ESC/POS thermal printers and makes A4 PDF invoices.

### Which languages does it support?
English, Hindi, Gujarati, Spanish, French, Nepali, Chinese and Tibetan.

### Where is my data stored, and how do I back it up?
On your own computer: `%APPDATA%\Criza Labs\CrizaVoise\` on Windows, `~/.local/share/dev.criza.crizavoise/` on Linux and `~/Library/Application Support/dev.criza.crizavoise/` on macOS. Use **Settings → Backup** to save a copy and keep it somewhere safe.

### Can I use it on several computers or online?
Out of the box, each computer has its own data. Criza Labs builds online billing, cloud sync and multi-computer or multi-branch setups on request: ask from **Add-ons → Tailored just for your business** or write to connect@criza.dev.

### Can I fork CrizaVoise or use the code in my own product?
Yes, under the GNU AGPL-3.0: if you share a changed version or offer it to others as an online service, publish its full source under the same licence, keep the LICENSE and NOTICE files, credit **"Based on CrizaVoise by Criza Labs (https://criza.dev)"**, and use your own name and logo. To build a closed-source product or service on it, get a [commercial licence](COMMERCIAL-LICENSE.md) from Criza Labs (connect@criza.dev).

## Privacy and internet use
Billing never needs the internet, and your business data never leaves your PC unless you send it. CrizaVoise goes online only for:
- **Update check:** once a day it asks GitHub for the latest version number (nothing about you or your data). Turn it off in **Settings → About**.
- **Add-ons:** opening Add-ons reads the signed add-on list, and installing downloads the add-on you chose.
- **Things you start:** sharing on WhatsApp, the WhatsApp Link add-on (works like WhatsApp Web on your PC), email and website links.

No analytics, no ads, no account. Details: [PRIVACY.md](PRIVACY.md).

## Development

| | |
|---|---|
| Stack | Flutter 3 (desktop), Riverpod, sqflite + sqflite_common_ffi, `pdf` + `printing`, ARB l10n |
| SDK | Flutter stable (3.47+) · on Windows: Visual Studio 2022 Build Tools (C++) and **Developer Mode** on |

```bash
flutter pub get
flutter gen-l10n              # after editing lib/l10n/*.arb
flutter analyze
flutter test
flutter run -d windows        # or linux / macos
flutter build windows         # → build/windows/x64/runner/Release/crizavoise.exe
ISCC.exe installer.iss        # → dist/CrizaVoise-Setup-<version>.exe (Inno Setup 6)
dart run flutter_launcher_icons   # after changing assets/brand/icons/icon-1024.png
```

**More docs**
- Changelog: [CHANGELOG.md](CHANGELOG.md)
- Brand guidelines: [docs/brand.md](docs/brand.md)
- Optional licence-key system (switched off; `AppConfig.licensingEnabled`): [docs/licensing.md](docs/licensing.md), [tool/license-admin](tool/license-admin/README.md)
- Performance baseline: [docs/performance.md](docs/performance.md)
- Design tokens: `lib/theme/tokens.dart`
- Contributor notes: [CLAUDE.md](CLAUDE.md)

## Contributing
Issues and pull requests are welcome. See [CONTRIBUTING.md](CONTRIBUTING.md).

## Disclaimer
CrizaVoise and its add-ons are provided **"as is", without warranty of any kind**, and you use them at your own risk. Criza Labs and its founders are not responsible or liable for wrong invoices or tax figures, lost data, penalties or any other loss, to the fullest extent the law allows. Check your documents with a qualified professional and keep backups. Full terms: [TERMS.md](TERMS.md), [PRIVACY.md](PRIVACY.md) and the [licence](LICENSE) (sections 15 and 16).

## License and credit
CrizaVoise is licensed under the [GNU Affero General Public License v3.0](LICENSE) (AGPL-3.0-only). Versions up to 1.2.6 were released under the Apache License 2.0 and keep it. Anyone who conveys this code or a version based on it, including over a network, must publish its source under the same licence and keep the [NOTICE](NOTICE) file, which also requires this credit line in the README and About screen:

> Based on CrizaVoise by Criza Labs (https://criza.dev)

For closed-source or hosted use without these obligations, see the [commercial licence](COMMERCIAL-LICENSE.md). The CrizaVoise and Criza Labs names and logos are not covered by the code licence. See [TRADEMARKS.md](TRADEMARKS.md).

Every third-party licence is in [THIRD_PARTY_NOTICES.md](THIRD_PARTY_NOTICES.md) and in the app under **Settings → About → Open-source licenses**.

## Credits
Designed and built by **[AbrarAli S.](https://criza.dev/about/team#abrar-ali)**, published by **Criza Labs** — https://criza.dev. Need a custom build, online billing or help for your business? Write to connect@criza.dev.

<sub>Acknowledgement: the first version of the code came from Invoiso (MIT License); its notice is kept in THIRD_PARTY_NOTICES.md.</sub>
