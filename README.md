# Team Claude Config

团队级 Claude Code 配置中心，统一开发环境、代码规范和协作流程。

## 📁 目录结构

```
team-claude-config/
├── README.md              # 配置说明文档
├── .editorconfig          # EditorConfig 通用规则
├── .env.example           # 环境变量模板
├── install.sh             # 一键安装脚本（Linux/macOS）
├── install.ps1            # 一键安装脚本（Windows）
├── update.sh              # 配置更新脚本
├── validate.sh            # 配置验证脚本
├── vscode/                # VS Code 配置
├── cursor/                # Cursor 配置
├── jetbrains/             # JetBrains IDEs 配置
├── claude/                # Claude Code 专用配置
├── ci/                    # CI/CD 配置
├── docs/                  # 文档目录
├── scripts/               # 工具脚本
└── tests/                 # 配置测试
```

## 🚀 快速开始

### 安装配置

```bash
# Linux/macOS
./install.sh

# Windows PowerShell
.\install.ps1
```

### 更新配置

```bash
./update.sh
```

### 验证配置

```bash
./validate.sh
```

## 📖 文档

- [新人上手指南](docs/onboarding.md)
- [故障排查](docs/troubleshooting.md)
- [最佳实践](docs/best-practices.md)

## 🤝 贡献

欢迎提交 Issue 和 Pull Request！
