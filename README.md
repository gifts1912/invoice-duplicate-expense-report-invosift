# Duplicate Invoice & Expense Report · InvoSift

Duplicate invoice check and expense report: read Chinese e-invoices in PDF, OFD and XML from a folder, list number, date and amount, flag duplicate claims, and fill your company's expense Excel template. Parsed locally; no verification.

## Features

- Read PDF, OFD and XML e-invoices and QR code photos from a whole folder at once
- Extract invoice number, date, amount, tax and seller into one table
- Flag duplicates by invoice number, identical files, other formats and past claims
- Fill your company's own expense Excel template through a column mapping
- Files are parsed locally; the model only sees masked text when a field is unreadable

# 电子发票查重与报销表 · InvoSift

> 把一个文件夹里的电子发票（数电票 XML、OFD、PDF、发票二维码图片）一次读完，找出重复报销，按公司自己的 Excel 模板填好报销表。**不做发票真伪查验。**

## 解决什么问题

月底报销时，PDF、OFD、XML 混在一起，要逐张抄号码、日期、金额，还要人工核对有没有重复报销。InvoSift 在本机做这几件事：

- **读发票**：数电票 XML 直接读；OFD 先读包里附带的原始 XML，没有时读自定义标引或页面文字；PDF 读文字层，并解出页面上的二维码交叉核对；PNG/JPEG 图片只解发票二维码。扫描件（没有文字层、也没有能解的二维码）会标为“需复核”，不做 OCR。
- **查重**：
  - 同一个文件放了两次；
  - 同一个发票号码出现两次（数电票按 20 位号码，旧版发票按“代码 + 号码”）；
  - 同一张发票的 XML、OFD、PDF 都在：只算一张（保留 XML）；
  - 以前报销过：填表时可以登记到本机台账，下次扫描会认出来，登记按批次可撤销；
  - 疑似重复：金额、日期、销售方都相同而号码不同，只提示，不自动去掉。
- **核对**：金额 + 税额是否等于价税合计；PDF 的票面文字和二维码是否一致（不一致时两个值都列出来，不替你选）。
- **填报销表**：认出模板的表头行，建议列映射（可改，下次同一个模板自动沿用），从表头下第一行空行开始，按开票日期先后逐行写入。只改映射到的格子，样式、公式、数据验证、合并单元格和其他工作表都不动；合计行的公式打开时重算；写完重新打开逐格核对。空行不够时报错，不会写到合计行下面。模板本身从不覆盖，结果另存一份。
- **汇总表**：没有模板时，导出“发票汇总”和“重复与异常”两张表。

## 隐私

- 发票和模板都在本机读取和写入；查重、核对、填表不经过任何模型。
- 只有规则读不到某个字段时（版式特殊），才把那张发票的票面文字交给你正在用的智能体模型，交出前把个人抬头、身份证号、手机号、邮箱、银行账号换成 [姓名1]、[手机1] 这类代号。模型按格式回答并引用原文，插件逐字核对引用、核对格式和二维码，核对通过才写入，并在表里注明“需人工复核”。
- 扫描记录（最近 30 次）、台账、列映射存在本机产品目录里。

## 怎么用

**在智能体里**（Cursor、Claude Code、Codex、DeepSeek Harness）：直接说“检查这个文件夹里的发票有没有重复报销，填进 报销模板.xlsx”。MCP 工具：

| 工具 | 做什么 |
|---|---|
| `scan_invoices` | 读文件夹或文件，查重，返回扫描编号 |
| `get_invoice_text` | 规则没读全的发票：打码后的票面文字 |
| `submit_invoice_fields` | 提交模型读出的字段，插件逐字核对 |
| `read_expense_template` | 看模板表头和列映射建议 |
| `fill_expense_template` | 填写模板，另存，回读核对；可登记台账 |
| `export_invoice_summary` | 导出汇总表和重复与异常清单 |

**本机页面**：`invosift serve`，在浏览器里选文件或文件夹、看查重结果、选模板、核对列映射、下载填好的 Excel。地址带 `?demo=1` 或点“一键示例”可以用随包的虚构示例试一遍。没有 Pro 时可以免费处理 5 批自己的发票，无需登录：一个发票文件夹（或一起上传的一批文件）算一次，不按张数算，两小时内读票、补字段、填表、导出汇总都算同一次，内置示例不计次。用完后处理新的发票文件夹需要 Pro，内置示例仍能看到查重结果和模板表头。DeepSeek Harness 里在右侧栏打开。

**命令行**：

```bash
invosift scan ./发票 --json
invosift template --template 报销模板.xlsx
invosift fill --scan latest --template 报销模板.xlsx --out 报销单.xlsx --map "备注=note" --record --batch "2024-11 差旅"
invosift summary --scan latest --out 发票汇总.xlsx
invosift ledger
```

## 不做什么

- 不做发票真伪查验（真伪请到国家税务总局全国增值税发票查验平台核对）。
- 不做 OCR，不对接报销或财务系统，不做审批流。
- 只认 `.xlsx` 模板；`.xls`、`.et`、`.xlsm` 请先另存为 `.xlsx`。

## 支持的格式

| 格式 | 读法 |
|---|---|
| 数电票 XML（`EInvoice`） | 结构化字段，最可信 |
| 电子发票标准写法 XML（`eInvoice`） | 结构化字段 |
| OFD | 附件原始 XML → 自定义标引 → 页面文字 |
| PDF | 文字层 + 二维码图片；最多读前 5 页 |
| PNG / JPEG | 只解发票二维码（号码、日期、金额） |

第三方组件的许可证见随包的 `THIRD_PARTY_NOTICES.txt`。

## Install

### DeepSeek Harness

```bash
dsh plugin --profile web add dsh-invoice-duplicate-expense-report-invosift
```

### Claude Code, Codex and Cursor

```bash
npx -y invoice-duplicate-expense-report-invosift-mcp@latest install
```

The same program also runs as `invosift mcp` after install. Files stay on this computer.

## Example

Open the product page for a worked example and the current version: https://zhiyuanv.com/invosift.html

```bash
invosift --help
```
