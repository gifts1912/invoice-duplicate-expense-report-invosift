# Duplicate Invoice & Expense Report · InvoSift

Duplicate invoice check and expense report: read Chinese e-invoices in PDF, OFD and XML from a folder, list number, date and amount, flag duplicate claims, and fill your company's expense Excel template. Parsed locally; no verification.

## MCP configuration

```json
{
  "mcpServers": {
    "invosift": {
      "command": "npx",
      "args": ["-y", "invoice-duplicate-expense-report-invosift-mcp@latest", "mcp"]
    }
  }
}
```

Node.js 24 or newer is required. The server runs on this computer and does not upload the files it reads.
