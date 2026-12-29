# AInvest Workspace

<img src="public/logos/app-logo.svg" width="80" alt="AInvest Workspace">

面向投研和增长团队的多账号桌面工作台。基于 [叠号社区源码](https://github.com/ldjx7/multi-agent-account-manager/tree/8cc6a7597cd1879fb704227c9c498d7ce2efa565) v0.9.19 独立定制，当前打包目标为 Apple Silicon Mac。独立 Fork，未经 AInvest 官方签名或背书。

[下载构建产物](https://github.com/MetapeAI/ainvest-agent-manager/actions/workflows/ainvest.yml) · [修改记录](NOTICE.md) · [上游说明](README.upstream.md) · [许可证](LICENSE)

## 安装

登录 GitHub，选择上方工作流中最近一次成功的运行，在 Artifacts 下载 `AInvest-Workspace-macOS-arm64`。解压后在该目录执行 `shasum -a 256 -c SHA256SUMS.txt`，确认通过后打开 DMG，将 AInvest Workspace 拖入「应用程序」。构建使用本地临时签名，未经 Apple 公证，macOS 可能限制打开。仅在核实代码及来源后运行。

应用标识为 `ai.metape.ainvest.workspace`，默认数据目录为 `~/Library/Application Support/ai.metape.ainvest.workspace`。可与叠号共存，不会自动迁移已有登录状态。更新时从本仓库的 Actions 下载新构建，退出应用后替换同名程序。

## 使用

1. 新建资料库时，站点列表预置 AInvest。选择站点并添加账号，按网站提示登录。若已删除，可在「自定义站点」选择 AInvest 预设恢复。顶栏「AInvest ↗」会用系统浏览器打开官网，与应用内账号会话分开。
2. 为需要参与协作的 AI 平台分别添加账号，创建群聊。打开群聊知识设置，在「共享技能」选择以下预设并保存。每次按任务选择所需的技能。
3. 提供允许分享的资料及日期范围。预设仅提供协作指令，不包含实时行情、付费数据、AInvest 内部 API 或交易权限。发送前请核对各群成员可见的数据。

| 预设 | 适用任务 | 建议输入 |
| --- | --- | --- |
| 盘前简报 | 核对催化剂和交易时段 | 关注列表、交易日期、新闻来源 |
| 财报复核 | 对照指引、实际值与预期 | 季报、公告、预期来源 |
| 多空辩论 | 寻找反证和后续观察指标 | 待验证假设、独立来源 |
| 增长复盘 | 分析转化及实验设计 | 脱敏渠道漏斗、统计口径 |

## 从源码打包

在 Apple Silicon Mac 准备 Node.js 22、稳定版 Rust 和 Xcode 命令行工具。于项目根目录运行以下命令。

```bash
bash scripts/build-ainvest.sh
```

脚本安装锁定的 npm 依赖，检查 TypeScript，下载 sing-box 辅助程序，编译 Tauri 社区版并生成 `AInvest-Workspace-arm64.dmg` 与校验文件。仅验证前端可运行 `npm ci && npm run build`。不要将本地会话、密钥或内部业务数据提交到公开仓库。

## 隐私与范围

本工作流不注入上游私有 Pro 扩展、官方云服务地址和官方使用统计端点。访问外部站点、登录或调用 AI 时，相关数据会发给所选服务。参考[上游隐私说明](PRIVACY.md)。上游移动端、网站、浏览器扩展和服务端保留原有实现，未作为 AInvest 产品发布。
