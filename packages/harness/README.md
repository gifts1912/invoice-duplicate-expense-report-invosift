# Duplicate Invoice & Expense Report · InvoSift (`dsh-invoice-duplicate-expense-report-invosift`)

Check Chinese e-invoices for duplicate claims and fill your company's expense Excel template inside DeepSeek Harness.

- Reads 数电票 XML, OFD, PDF (text layer + QR code cross-check) and PNG/JPEG photos of the invoice QR code from a folder
- Flags the same invoice number twice, the same file twice, the same invoice in several formats, invoices recorded as claimed before, and suspected duplicates
- Fills the template in place: styles, formulas and data validations are kept, and the result is read back and checked
- Files are parsed on your computer; only masked invoice lines are shown to the model when a field could not be read by rules
- Does not verify whether invoices are genuine

Homepage: https://zhiyuanv.com/invosift.html
