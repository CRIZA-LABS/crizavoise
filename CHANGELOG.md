# Changelog

## 1.3.3 — 2026-12-02

### Added
- **Save as Paid.** A new green button next to Create Invoice (Ctrl+Shift+S) marks a new bill as paid in full and saves it in one step. It also finalizes a draft as paid. To record a part payment, use the Payment section on the right as before; Save Draft (Ctrl+D) still keeps a bill for later.

## 1.3.2 — 2026-12-01

### Fixed
- **Add-ons come back by themselves.** If an add-on that is switched on stops unexpectedly (for example WhatsApp Link after a browser problem), CrizaVoise starts it again after a few seconds, up to three times in ten minutes. You no longer need to switch it off and on.
- WhatsApp Link 1.2.1 (from the add-on store) fixes "start failed" on computers where Edge hands its window to a new process.

## 1.3.1 — 2026-11-30

### Changed
- **Clearer Terms and Privacy Policy.** A short notice at the top of the Terms says plainly that CrizaVoise, its add-ons and updates are provided "as is", without warranty, and that Criza Labs is not liable for wrong figures, lost data or other loss. The terms now also cover add-ons, keys, updates and help, and say that nothing in the app is tax or legal advice. The app asks you to accept the updated terms once.

## 1.3.0 — 2026-11-30

### Changed
- **New licence: GNU AGPL-3.0.** CrizaVoise stays free to download and use in any business, and its code stays open. Anyone who shares a changed version, or runs it as an online service for others, must publish its source under the same licence and keep the credit. Companies that want to build a closed product or service on it can buy a commercial licence from Criza Labs (connect@criza.dev). Versions up to 1.2.6 keep the Apache License 2.0.
- The Terms of Use name the new licence; the app asks you to accept them once.

## 1.2.6 — 2026-11-30

### New
- **Arrow keys everywhere.** Up and Down move between fields on any form; arrows move between buttons, dashboard tiles, sidebar and Settings items, and Enter or Space presses the one in focus. Lists, bill lines and search results keep their own arrows.
- **Faster billing.** After you add an item (from search, a barcode, Custom item or New product), the cursor goes straight back to the product search for the next one.
- **WhatsApp where the bill is.** When WhatsApp Link is linked, a WhatsApp button shows in every invoice row, on the screen after saving and in the invoice details, and Ctrl+W sends the saved bill.
- **Add-ons:** each installed add-on has an on/off switch on its card, with a clear status; the cards no longer swap places when the store list loads.
- **More custom work on request:** online billing software, cloud setup and sync, several computers or branches, and moving your data in from Excel, Tally or Vyapar.

### Changed
- Screen headers follow the light and dark theme (no black bars).
- The sidebar no longer shows a "MORE" label.

## 1.2.5 — 2026-11-30

### New
- **Every shortcut on screen.** Switch on key hints (K, or the keyboard icon) and each button shows its key: Create (Ctrl+S), Save draft (Ctrl+D), Preview (Ctrl+O), Print (Ctrl+P), Custom item (Ctrl+M), product search (Ctrl+F), Select customer (F3), New invoice (Ctrl+Q). Lists and bill lines show a short strip of their keys.
- **Ctrl+D** saves the bill as a draft.
- **Ctrl+F and Ctrl+N on every list.** Ctrl+F jumps to the list's search box, Ctrl+N makes a new customer, product, supplier, bill or invoice.

### Changed
- After you add an item from the product search, the cursor goes back to the search box, ready for the next item.
- The keys list (? or F1) shows three columns, so every key fits without scrolling.
- Buttons show their names without "(Ctrl+…)"; the keys show with key hints instead, and tooltips write them one way (Ctrl+O).

## 1.2.4 — 2026-11-30

### New
- **Same keys on every list.** Invoices, Quotations, Receipts, Customers, Products, Suppliers and Purchase bills: Up and Down move the highlight (Down from the search box goes into the list, Up on the first row goes back), Enter opens the row, Left and Right turn the page, Home and End jump to the first or last row, Esc clears the highlight.
- **Pick the customer with F3** (or Alt+C) from anywhere in a new bill. In the picker, type to search, Up and Down move, Enter picks.

### Changed
- The product search list in a new bill is a clear panel: the highlighted product stands out, and pointing at a row highlights it too.

### Fixed
- Key hints (K) no longer shrink the dashboard tiles: each key sits inside the corner of its button or next to its sidebar label.
- The New invoice tile on the dashboard is the same size as the others.

## 1.2.3 — 2026-11-30

### New
- **Bill lines by keyboard.** In a new bill, Up and Down pick a line (Down from the product search jumps to the lines), + and - change its quantity, Enter lets you type the quantity, Delete removes the line, E opens the full edit, and Ctrl+I shows that line's prices. Esc clears the pick.
- **Quick quantity.** Each bill line has a small - [quantity] + box, so you can change it without opening the edit window.
- **Item info, Enter.** In Ctrl+I, Enter adds the searched item to the bill, or edits the quantity of the picked line. Esc closes.
- **WhatsApp settings** (Add-ons > WhatsApp Link > WhatsApp settings): live status and QR code, Link again (new QR), Restart, Unlink and the log for support.

### Changed
- Add-ons are small cards in a grid, with one main button each and the rest in the ⋮ menu. Custom work (own PDF template, custom fields, white label, industry build) moved from Settings to the bottom of Add-ons as small cards.
- The keys list (? or F1) is a compact two-column window.
- The sidebar shows the More items all the time, without a dropdown.
- No scroll bars: pages still scroll with the mouse wheel, touchpad and keys.

### Fixed
- Add-ons recover from a crash or power cut: programs an add-on left running are closed before it starts, stops, updates or is removed, so these no longer fail halfway.
- WhatsApp Link 1.2.0 (free update in Add-ons) works again with the latest WhatsApp Web and repairs itself when it gets stuck.

## 1.2.2 — 2026-11-30

### New
- **Top bar.** Search items, customers and bills from any screen (Ctrl+K or /); Enter on an item shows its prices. New invoice, key hints, help and your account menu (My account, Accessibility, About, Sign out) sit there too, with the company switcher.
- **GSTR-1 file for the GST portal.** Reports > GST returns > Export now also saves a GSTR-1 JSON file to upload at Returns > GSTR-1 > Prepare offline > Upload, with a short how-to. Uploading does not file anything: check the tables on the portal before you file.
- **Add-ons in the sidebar** (More > Add-ons, or press A), with a "More details" link and a free 7-day trial.

### Changed
- Softer layout: screens sit in rounded panels and the sidebar has no hard edge. On smaller windows the sidebar starts as icons, so bills get more room.
- Settings is a short, grouped list (Business, Bills and items, Data and app) that scrolls, so every section is reachable on small screens.
- An add-on installs only when your add-on key covers it.

### Fixed
- Add-on keys are kept for this computer, not per company, so switching or replacing a company no longer turns WhatsApp Link off.
- The Add-ons and About settings could be cut off on short windows.
- Company Info no longer overflows on narrow windows.

## 1.2.1 — 2026-11-30

### New
- **Keyboard keys.** One key opens a screen when you are not typing: H Home, N New invoice, B Quick bill, I Invoices, Q Quotations, C Customers, P Products, U Purchase bills, L Suppliers, R Reports, S Settings. Esc leaves a box, then goes back. Press ? or F1 for the full list.
- **Key hints.** The keyboard icon at the top of the sidebar (or K) shows each key on its button. Remembered per user.
- **Item info (Ctrl+I).** In Products and New Invoice, see an item's sell and buy price, margin, stock, lowest, highest and average sold price, the last prices to this customer, recent sales and purchases. Press Ctrl+I or Esc to close. The buy price stays hidden from staff when Settings keeps it for admins only.

## 1.2.0 — 2026-11-30

### New
- **GST returns report** (Reports → GST returns): pick a month and see the GSTR-3B summary (taxable value, IGST, CGST, SGST, tax on purchases) and the GSTR-1 sections worked out from your invoices: sales to registered customers (B2B), B2C small by rate, B2C large, credit and debit notes, the HSN summary and the documents issued. It warns about anything to check, such as a missing GSTIN or HSN code.
- **Export for accountant:** saves CSV files in the GST offline tool's column order (b2b, b2cs, b2cl, cdnr, hsn, docs and a summary). CrizaVoise does not file returns; check the figures before filing.

## 1.1.4 — 2026-11-30

### New
- **Add-on keys for one computer.** Settings → Add-ons shows this computer's code (with a Copy button), and "Get a key" includes it. A key made for that code works only on that computer; keys without a code keep working anywhere. The add-ons check the code themselves.

## 1.1.3 — 2026-11-30

### Changed
- **Shorter product form.** Quick code and Barcode sit side by side in the New and Edit product forms, with shorter hints.

## 1.1.2 — 2026-11-30

### Changed
- **Shorter product rows.** The Product / Service tag sits next to the name instead of on its own line, so about half again as many products fit on screen.

## 1.1.1 — 2026-11-30

### Changed
- **Softer, more consistent look.** Buttons, text fields and menus share one corner size, with gentler borders and a clear focus ring.
- **Invoices list:** a light header like the other lists, plain action icons instead of boxed buttons, and the due date with its Overdue tag shown in full. Amounts are never cut off.
- **Products:** search, filter, sort and column settings fit on one row.
- **New invoice:** View, Preview, Download, Print and WhatsApp are compact buttons on one line, and Create keeps its full label.

### Fixed
- Dashboard tiles no longer cut off their labels ("Outstanding") or warnings ("1 out of stock", "3 overdue").

## 1.1.0 — 2026-11-30

### New
- **Barcodes.** Products have a Barcode field (also in CSV import and export). Scan a product's barcode in the billing search with a USB or Bluetooth scanner and it is added straight away, even when you scan quickly.
- **Add-on store** in Settings → Add-ons: install and update add-ons with one click. Downloads are checked against a list signed by Criza Labs before anything is installed, and add-ons share one runtime, so each download is small.
- **One add-on key.** Paste it once; it can unlock one add-on, several or all of them, and shows who it is for and until when. Add-ons it covers start by themselves.
- **Barcode Labels** add-on (paid): "Print barcode labels" on the Products screen, for A4 label sheets (65, 40 or 24 per page) and label-roll printers (50 x 25 and 38 x 25 mm), with name, price and an EAN-13 / UPC / Code 128 barcode.
- Add-ons can add their own buttons to screens (add-on actions), starting with Products.

### Changed
- **Privacy Policy:** explains what the add-on store downloads and from where. You are asked to accept it once.

### Fixed
- Linux .deb packages now list the libraries they need, so apt installs any that are missing.

## 1.0.3 — 2026-11-29

### Fixed
- **Linux: the database now opens on a standard Ubuntu.** The app looked only for the SQLite developer file, which a normal Ubuntu install doesn't have, so the Ubuntu 22.04 package could fail to start. It now also uses the system's runtime library.
- macOS builds now state their real minimum, macOS 12 (Monterey).

## 1.0.2 — 2026-11-29

### New
- **"Criza" PDF template**, the new house style: a quiet letterhead, the document title with the Criza red dot, an "Amount due" card, a light table with hairline rows and right-aligned numbers, and the thank-you note in the footer. Works with every PDF setting (logo, GST split, UPI QR, bank details, signature, watermark, text sizes). Settings → PDF → Templates.
- **Support the developer**: a quiet "Buy me a coffee" link in Settings → App info. The app stays free; no popups.
- **Add-ons** (Settings → Add-ons): optional extras installed as a folder and unlocked with their own licence key. The first is **WhatsApp Link** (paid): link your WhatsApp once with a QR code, then "Share on WhatsApp" sends the bill straight to the customer's chat. Without it, sharing works exactly as before. Ask connect@criza.dev for add-ons.

### Fixed
- **Read aloud works on Windows.** It stayed silent because of an unsupported voice check. It now picks an installed voice for your language, falls back to English (and reads invoices in English) when that voice isn't installed, and the stop button follows the speech.
- **Sharper PDF previews.** Pages are drawn at about twice the screen resolution, so text is crisp, also when zoomed.

### Changed
- **Terms of Use and Privacy Policy** updated to match criza.dev: who Criza Labs is, grievance officers and contact numbers, your data rights, Gujarat courts and the Consumer Protection Act, and new sections on paid add-ons and WhatsApp Link (unofficial; WhatsApp may restrict numbers that spam). You are asked to accept them once.

## 1.0.1 — 2026-11-29

### Fixed
- **First run no longer gets stuck on the recovery code screen.** After creating an account, "Continue" did nothing; it now opens the setup wizard. If you were stuck on 1.0.0: close the app, open it again and sign in with the account you created.

### New
- **Update check.** Once a day the app checks for a newer version and offers it; Settings → App info has "Check now" and a switch to turn the daily check off. Installing over the old version keeps all your data. The Privacy Policy explains what is checked (version number only), so you are asked to accept it again once.

## 1.0.0 — 2026-11-10

First release of **CrizaVoise by Criza Labs**.

### Identity
- New name, app ID (`dev.criza.crizavoise`), Terms of Use and Privacy Policy (accepted on first launch).
- **Free and open source** under the Apache License 2.0, with a NOTICE file that forks must keep ("Based on CrizaVoise by Criza Labs"). Brand names and logos are covered by TRADEMARKS.md.
- Brand "Ink · Paper · Stamp" (no blue). The app icon is a bill being printed, with dark and light versions. The full logo is "CRIZA VOISE.", built like the Criza Labs logo.
- Light and dark themes from one token set. All text passes WCAG AA, enforced by tests.
- Existing data is moved automatically from the old install (backup zip, copy, verified open, then the old folder is removed).

### New
- **Optional licence-key system, switched off** (`AppConfig.licensingEnabled = false`): the app is free, with no trial, licence screen or device code. When turned on: a 30-day trial, then a licence (6 months, 1 year or lifetime), fully offline. Licence keys are signed by Criza Labs and tied to one computer. When a trial or licence ends, everything stays viewable, printable and exportable; only saving new documents waits for activation. Reminder banner in the last 7 days. See Settings → Licence.
- **Create your account** on first run: owners choose their own username and password. The built-in default login is no longer shown.
- **Recovery codes.** Each admin gets a one-time recovery code to reset a forgotten password offline. Existing admins are offered one at sign-in.
- **Forgot password** has two ways back in: your recovery code, or a one-time code from Criza Labs support. The old reset key from the original project no longer works.
- **Custom invoice numbers.** Off by default; an admin chooses who may use them. Numbers are unique and follow the GST format (16 characters max). Changing an existing number is admin-only, needs a reason and a password, and is recorded in an audit trail.
- **Product quick codes** (e.g. `R5`, `101`). Type the code and press Enter to add the product. Codes are searchable everywhere and included in CSV import/export.
- **Share on WhatsApp.** Saves the PDF, opens the customer's chat with a ready message (including your UPI ID), and shows a step-by-step guide.
- **Read aloud.** Invoices and totals can be spoken, in Indian English, Hindi or Gujarati voices where installed.
- **Gujarati** language, with Gujarati fonts on screen and in PDFs.
- **Reduce motion** setting (the computer's setting is also respected).
- **Logos of any size.** Logos, signatures and watermarks are resized automatically, with advice on the best size.
- **Quick bill.** One tap from the dashboard: a walk-in customer is filled in and the cursor waits in product search.
- **Payment reminders.** Unpaid invoices get a ready, editable reminder (balance, due date, UPI ID) to send on WhatsApp or copy for SMS.
- **Quick PIN sign-in** with avatars and a large number pad. It locks after 5 wrong tries until the password is used. Managed under My account (sidebar).
- **Product photos.** Shown in the product list and invoice search; resized to about 15 KB each and included in backups.
- **Voice typing** in product search (uses Windows' own dictation, Win + H).
- **Sound when saved** (optional, Settings → Accessibility).
- **Dashboard action tiles:** Quick bill, New invoice, quotation and receipt, Find an invoice, Customers, Products.
- **Windows installer** (per-user, no admin rights needed; data is kept on uninstall).
- **Licence admin app** for Criza Labs (`tool/license-admin`): customers, keys, renewals, PC moves, revocation, reset codes and an activity log.

### Improved
- Navigation: 5 main items plus "More"; nothing removed.
- Consistent banners, stat tiles, cards and status colours across screens. Toggles are clearly visible when on.
- Help search, the PDF viewer and the receipt-printer encoder no longer use GPL, LGPL or commercial libraries; every dependency is MIT, BSD, Apache or MPL.
- No network calls: the update check, analytics, remote FAQ and donation links were removed. (A lenient online licence check exists but is off until a licence server is hosted.)
- PDFs, receipts, reports and charts use CrizaVoise colours by default; the theme-colour presets are on-brand.
- Faster PDFs: fonts load once in the background instead of on every document.
- Every icon-only button has a label for screen readers; Hindi and Gujarati cover all new screens.
- Terms: liability is capped at fees paid in the last 6 months (nil if nothing was paid), and all payments are non-refundable.

### Known issues
- Gujarati and Hindi conjunct letters may not join correctly in PDFs (a limitation of the PDF library); check a real invoice.
- "Rs." stays the default for Indian rupees; ₹ can be chosen for new documents in Invoice settings.
- The app is unsigned, so Windows Smart App Control blocks it until it's code-signed.
