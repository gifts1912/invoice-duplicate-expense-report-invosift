# 电子发票查重与报销表 · InvoSift（`dsh-invoice-duplicate-expense-report-invosift`）

在 DeepSeek Harness 里批量读取发票、找出重复报销，并按列映射填进公司自己的报销 Excel 模板。

- 读取数电票 XML、OFD、PDF（文字层，并用二维码交叉核对）和发票二维码的照片或截图（PNG/JPEG）
- 查出：同一发票号码出现两次、同一个文件放了两次、同一张发票的多种格式（只算一次）、本机台账里报销过的、金额日期销售方都相同的疑似重复
- 原地填写模板：样式、公式、数据验证都保留，写完回读校验
- 文件在本机解析；只有规则读不到字段时，才把打码后的票面文字交给你正在用的模型
- 不做发票真伪查验

官网：https://zhiyuanv.com/invosift.html
