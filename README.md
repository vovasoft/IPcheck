# IPcheck

欢迎使用 **IPcheck**！这是一个简单而实用的网络检测工具，帮助你快速检查 IP 地址和端口的可达性。

## 功能

- **Ping 检测**：验证目标 IP 是否可达。
- **Curl 检测**：检查 URL 的可访问性。
- **Telnet 检测**：测试 IP 和端口的连接状态。

## 使用方法

1. **克隆仓库**

   ```bash
   git clone https://github.com/vovasoft/IPcheck.git
   cd IPcheck
   ```

2. **编辑配置文件**

   在 `ipconf` 文件中添加你想检测的 IP、端口和 URL。

   示例格式：

   ```plaintext
   # IP 和端口
   192.168.1.1:80
   8.8.8.8:53

   # 仅 IP
   10.0.0.1

   # 完整 URL
   https://api.example.com/health
   ```

3. **运行脚本**

   ```bash
   chmod +x network_check.sh
   
   ./network_check.sh ping
   ./network_check.sh curl
   ./network_check.sh telnet
   ```
   
   选择 `ping`、`curl` 或 `telnet` 作为检测方法。

## 注意事项

- 确保网络连接正常。
- 配置文件需按格式填写。

## 贡献

欢迎提交问题和贡献代码！请通过 GitHub 提交 Pull Request。

## 许可证

MIT License

---

让 IPcheck 帮你轻松掌控网络状况！🚀
