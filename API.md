# 单总线读数接口草案

建议导入名为 `iot_onewire`。以下为讨论用伪签名，未承诺 K ABI。

```text
read_measurement(input, options) -> Result
onewire_diagnostic(error) -> Diagnostic
```

| 契约 | 含义 |
| --- | --- |
| 输入 | 设备事件和连接状态，首个夹具使用「为单总线读数构造最小有效设备事件和连接状态，调用 read_measurement。对照组覆盖短时断线后重放两条事件」 |
| 成功 | 返回设备快照与同步记录，可按[验收用例](ACCEPTANCE.md)复核 |
| 失败 | 保留错误分类和出错上下文。已确认数据不得重复入账 |
| 生命周期 | 调用方持有输入。跨调用保存的数据须显式复制或转移所有权 |
