# Duplicate Invoice & Expense Report · InvoSift (`dsh-invoice-duplicate-expense-report-invosift`)

Check Chinese e-invoices for duplicate claims and fill your company's expense Excel template inside DeepSeek Harness.

- Reads 数电票 XML, OFD, PDF (text layer + QR code cross-check), rail e-tickets and PNG/JPEG photos of the invoice QR code from a folder
- Flags the same invoice number twice, the same file twice, the same invoice in several formats, invoices recorded as claimed before, and suspected duplicates
- Fills the template in place: continues after rows that are already filled, adds rows above the total row when the blank ones run out, keeps styles, formulas and data validations, and reads the result back to check it
- Files are parsed on your computer; only masked invoice lines are shown to the model when a field could not be read by rules
- Does not verify whether invoices are genuine

Homepage: https://zhiyuanv.com/invosift.html

To open it without a file, click “+” in the right sidebar and pick the **InvoSift** card.
