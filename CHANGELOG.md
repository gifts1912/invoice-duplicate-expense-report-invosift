# Changelog

## 0.1.28 — 2026-12-30

恢复推荐卡片展示位置、可见时长及后续使用情况的统计，沿用已选的推荐偏好。

Restore the updated recommendation panel measurements for card position, visible time and follow-up use. Your recommendation settings still apply.

## 0.1.24 — 2026-12-30

改进推荐反馈统计，区分卡片展示位置与实际可见时长，并遵循推荐偏好设置。

Improve recommendation feedback measurement, including which suggestions were visible and for how long. Respect the selected recommendation preference.

## 0.1.23 — 2026-12-30

按当前工作场景推荐相关工具，支持服务端更新推荐内容。菜单卡片实际可见后才记录曝光，独立于任务提示的展示频率。

Improve related tool suggestions with workflow context and remotely managed recommendations. Keep menu impressions separate from task prompts.

## 0.1.22 (2026-12-30)

- Show the product catalog once in the paid account panel. Keep the product website available before purchase and refresh the offer when the purchase dialog opens.

## 0.1.21 (2026-12-29)

- Upgrade bilingual ASO display name, search keywords, real-UI documentation, and DeepSeek Harness integration metadata.

## 0.1.20 (2026-12-28)

- Fixed WeChat Pay QR codes getting cut off in short sidebars. A checkout view is counted only after the code loads and is visible.

## 0.1.19 (2026-12-26)

- Billing & Account UI: Remove legacy 7-day refund copy and in-plugin refund button across web panels, paywall banners, and skill guides.

## 0.1.18 (2026-12-25)

- DeepSeek Harness desktop app: syncing a purchase made on the website now opens the browser with one click, instead of showing a link to click again.

## 0.1.17 (2026-12-25)

- DeepSeek Harness: the "+" page in the right sidebar now has a card for this plugin that says what it does; a click opens the plugin.
- DeepSeek Harness: when a session moves into a Git worktree, the plugin follows it there.
- DeepSeek Harness: introductions from several Yunfan plugins now share one card that leaves by itself and shows in at most two starts, instead of a strip per plugin.
- Pro purchases made on the website can be synced into the plugin with one click, and members are counted correctly.

## 0.1.16 (2026-12-23)

- Fixed: when an AI agent ran this tool from a conversation, the anonymous usage count was not sent. Nothing is sent from Claude, as before.

## 0.1.15 (2026-12-23)

- Recommendations of our other tools look the same everywhere: one card with an icon, a title and a line of text. A click anywhere on the card opens the product's page.
- If signing in cannot be finished after the code was accepted, the message now says to ask for a new code instead of blaming the mail service.
- NoteHandoff is described as a notes app for everyone, not only developers.

## 0.1.14 (2026-12-22)

- The Pro window is shorter: it no longer links to the page of the plugin you already have.
- New users see one recommendation of NoteHandoff, our free AI notes app, the first time they open the panel. It appears once per computer, and "don't recommend this" turns it off.
- Recommendations of NoteHandoff share one card design.

## 0.1.13 (2026-12-22)

- Signing in to Pro now works where the home folder cannot be written, such as inside a sandboxed agent. The sign-in is kept in a temporary folder or in memory instead, and the panel says that you may need to sign in again later.

## 0.1.12 (2026-12-22)

- Fixed: the link that switches the payment window between WeChat Pay and a bank card did nothing.
- Easier to read: stronger contrast for the example strip and the payment status, and the price note always matches the amount charged.

## 0.1.11 (2026-12-22)

- Free without counting uses: reading and the duplicate check are unlimited, and batches of up to 5 invoices (after removing duplicates) can be filled into a template and exported for free. Pro fills and exports batches of any size; without it the scan and the column mapping of a larger batch are kept.
- The upgrade window says what is free and what the step needs.
- The payment window can switch between WeChat Pay and a bank card.

## 0.1.10 (2026-12-21)

- On a slow or dead network the page no longer waits for the account answer: its buttons work at once, instead of after up to 8 seconds.
- PDF invoices: many more are read completely. Seller, buyer, amounts and items are now found by their position on the page, so labels printed letter by letter, names wrapped onto a second line and older layouts with the seller at the bottom work; PDFs that rely on the standard Chinese fonts no longer come out empty.
- Rail e-tickets and air itineraries are read, including the XML format the finance ministry defines for them.
- QR codes: photos that are tilted, blurred or small are read more often and about nine times faster; Shenzhen blockchain invoices are recognised.
- New checks: the amount in words against the amount in figures, and a warning when one PDF holds several invoices. Trip sheets, contracts and other files that are not invoices are left out with a reason instead of being listed as unread invoices.
- Expense template: a half-filled form is continued after its last row, and invoices already in it are not entered again. When the blank rows run out, rows are added above the total row and the total formula is extended, instead of stopping with an error.
- Expense template: totals and other formulas that depend on the filled rows, including those on other sheets, are saved with their new values, so previews, phones and LibreOffice show the right amount instead of the template's old one. A total typed in as a plain number is left alone and pointed out.
- Expense template: columns such as machine number, buyer tax ID, amount in words and bank account are no longer mapped to the wrong field.
- Panel: the reason an invoice needs review is written out, invoice numbers can be copied with a click, invoices are readable in a narrow panel, the file pickers work from the keyboard, a template with several sheets lets you choose one, and the English panel is fully in English.

## 0.1.9 (2026-12-21)

- Recommendations: the panel offers other Yunfan tools at the same three moments as every Yunfan plugin: right after a task finishes, after a result has been on screen for a few seconds, and in the account panel's "More tools" list. One card at a time, dismissable with one click, never while you are typing or while a problem needs your attention.
- The card's slot now docks to the bottom of the window so a counted recommendation was really on screen.

## 0.1.8 (2026-12-21)

- VS Code: the card payment page opens beside the panel instead of over it, so paying no longer hides the panel (with two or more editor groups open it takes a tab as before).
- Narrow panels: the refund confirmation and error messages are no longer cut off.

## 0.1.7 (2026-12-20)

- Buying by card (outside mainland China): the card form starts loading as soon as the Pro window or the account panel appears, comes back into the panel by itself when it was slow to load, and is drawn dark in a dark panel.
- VS Code: the card payment page opens in the editor's own browser tab (VS Code 1.109 or later) instead of sending you to the system browser.
- An account that already has Pro is no longer handed an unpaid order.

## 0.1.6 (2026-12-19)

- DeepSeek Harness: the npm package now names its source repository, which the in-app plugin market needs to list it.
- DeepSeek Harness: copying from the panel works, and the welcome strip no longer covers other plugins' strips or the chat box.
- Buying: the buy button and price stay in view in a narrow panel, and you can pay by card inside the panel.
- A notice appears when a newer version is available.

## 0.1.5 (2026-12-17)

- Fixed: in VS Code, links in the panel (the website, buying, other tools) did nothing. They now open in your browser after VS Code asks once.

## 0.1.4 (2026-12-17)

- Fixed: the InvoSift panel did not open in newer DeepSeek Harness versions (0.3.0 and its previews).
- Inside Claude, InvoSift no longer sends any usage counts.

## 0.1.3 (2026-12-17)

- Update public repository and issue tracker links to `https://github.com/gifts1912`.

- Free for your first 5 invoice folders, without sign-in. A folder, or files uploaded together, is one use however many invoices it holds, and everything done with it within two hours is the same use; the built-in example never counts.
- Buying shows the WeChat Pay code at once, also inside Claude and Antigravity. Pro unlocks on payment; linking an email comes afterwards.
- Fixed: `invosift install cursor` installs into Cursor only, the same as `--hosts cursor`; an unknown host name is an error (exit code 2) instead of installing everywhere. The same goes for `uninstall`.
- Fixed: `invosift serve <folder>` uses that folder, and a missing folder is reported instead of ignored.

## 0.1.1 (2026-12-14)

- Pricing: InvoSift Pro is now a subscription — ¥3.9 / month in mainland China (WeChat Pay) or $19.9 / year elsewhere (card), renewed automatically, cancel any time. First-time subscribers get a 7-day free trial after signing up and are not charged before it ends. The trial without an account and the one-time purchase are gone; earlier one-time purchases remain valid forever.

- Migrate Official MCP Registry namespace to `com.zhiyuanv/invosift` and mirror public repo on GitLab.

## 0.1.0

- First public release. Duplicate invoice check and expense report: read Chinese e-invoices in PDF, OFD and XML from a folder, list number, date and amount, flag duplicate claims, and fill your company's expense Excel template. Parsed locally; no verification.
