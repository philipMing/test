# 新人上手指南

欢迎加入团队！这份指南将帮助你快速配置开发环境并开始使用团队统一的 Claude Code 配置。

## 📋 准备工作

### 前置要求

- Python 3.9+
- Node.js 18+
- Git
- 你的 IDE（VS Code / Cursor / JetBrains）

### 获取配置

```bash
# 克隆配置仓库
git clone <your-repo-url> team-claude-config
cd team-claude-config
```

## 🚀 快速开始

### 1. 运行安装脚本

**Linux/macOS:**
```bash
./install.sh
```

**Windows:**
```powershell
.\install.ps1
```

### 2. 配置环境变量

复制并编辑 `.env` 文件：

```bash
cp .env.example .env
```

编辑 `.env`，填入你的配置：

```
CLAUDE_API_KEY=your_api_key
TEAM_NAME=your_team
```

### 3. 验证安装

```bash
./validate.sh
```

## 📁 IDE 配置

### VS Code

1. 打开 VS Code
2. 按 `Cmd+Shift+P` (Mac) 或 `Ctrl+Shift+P` (Windows)
3. 选择 "Preferences: Open Workspace Settings (JSON)"
4. 复制 `vscode/settings.json` 的内容

或者，使用 VS Code 的设置同步功能导入配置。

### Cursor

1. 打开 Cursor
2. 进入设置
3. 复制 `cursor/settings.json` 的内容到用户设置

### JetBrains IDEs

1. 打开 PyCharm/IntelliJ
2. 进入 `File > Manage IDE Settings > Import Settings`
3. 选择 `jetbrains/` 目录中的配置文件

## 🤖 Claude Code 配置

### 系统提示词

团队自定义的系统提示词位于 `claude/system-prompts/`：

- `code-review.md` - 代码审查指南
- `refactor.md` - 重构指南
- `testing.md` - 测试生成指南

### 技能包

团队技能包位于 `claude/skills/`，可以通过 Claude 的 `/skill` 命令调用。

## 🔧 Git Hooks

安装 Git hooks 以在提交前自动检查代码质量：

```bash
# 复制 hooks 到你的项目
cp claude/hooks/* .git/hooks/
chmod +x .git/hooks/*
```

## 📚 下一步

- 阅读 [最佳实践](best-practices.md)
- 查看 [故障排查](troubleshooting.md)
- 熟悉团队的代码规范

## ❓ 需要帮助？

如有问题，请：

1. 查看故障排查文档
2. 在团队频道提问
3. 提交 Issue

祝你编码愉快！🎉
