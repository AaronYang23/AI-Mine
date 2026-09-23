# MCP 接入记录模板

复制此结构为 `mcp/<service-name>.md`，并在 `mcp/README.md` 加入链接。所有字段填写可公开的信息；地址如为私有服务，应使用占位符。

## 服务

- 名称：
- 用途和适用任务：
- 安装来源与版本要求（官方链接）：
- 传输方式：STDIO / Streamable HTTP
- 平台前提：
- 认证方式和所需环境变量名称（不写值）：

## 脱敏配置示例

以下仅示意 HTTP 服务的令牌引用；实际配置应选用该服务官方要求的字段，不要把令牌值写入仓库。

```toml
[mcp_servers.example]
url = "https://mcp.example.invalid/"
bearer_token_env_var = "EXAMPLE_MCP_TOKEN"
```

## 接入与验证

- 本机安装/配置步骤：
- 登录或授权步骤（在哪个客户端完成）：
- 启用后如何用 `codex mcp list` 与 `/mcp` 核对：
- 可运行的只读验证及预期结果：
- 常见故障与停用/移除方法：
- 最后核对日期：
