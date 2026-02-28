# 故障排查指南

常见问题及解决方案。

## 🔧 安装问题

### 安装脚本失败

**问题:** `./install.sh` 执行失败

**解决方案:**
```bash
# 确保脚本有执行权限
chmod +x install.sh install.ps1 update.sh validate.sh

# 检查是否有必要的依赖
python3 --version
node --version
git --version
```

### .env 文件问题

**问题:** 配置不生效

**解决方案:**
1. 确认 `.env` 文件存在
2. 检查是否有拼写错误
3. 确保没有多余的空格

```bash
# 验证 .env 格式
cat .env | grep -v "^#" | grep -v "^$"
```

## 🤖 Claude Code 问题

### API 密钥错误

**问题:** `401 Unauthorized` 或 `Invalid API key`

**解决方案:**
1. 检查 `CLAUDE_API_KEY` 是否正确
2. 确认密钥未过期
3. 检查是否有足够的配额

```bash
# 测试 API 密钥
curl -H "Authorization: Bearer $CLAUDE_API_KEY" \
     https://api.anthropic.com/v1/models
```

### 模型不可用

**问题:** 指定的模型无法访问

**解决方案:**
1. 检查模型名称是否正确
2. 确认你的账户有该模型的访问权限
3. 尝试使用默认模型 `claude-sonnet-4`

## 📁 IDE 配置问题

### VS Code 扩展无法安装

**问题:** 扩展安装失败

**解决方案:**
```bash
# 手动安装扩展
code --install-extension esbenp.prettier-vscode
code --install-extension ms-python.python

# 或者在 VS Code 中手动安装
# View > Extensions > 搜索并安装
```

### 设置不生效

**问题:** IDE 设置没有应用

**解决方案:**
1. 重启 IDE
2. 检查设置文件语法（JSON 必须有效）
3. 确认设置文件位置正确

## 🔐 Git Hooks 问题

### Hooks 不执行

**问题:** 提交时 hooks 没有运行

**解决方案:**
```bash
# 确保 hooks 有执行权限
chmod +x .git/hooks/*

# 验证 hooks 位置
ls -la .git/hooks/

# 测试 hook
.git/hooks/pre-commit
```

### Python linting 失败

**问题:** pre-commit hook 中 Python 检查失败

**解决方案:**
```bash
# 安装必要的工具
pip install ruff black mypy

# 或者使用项目虚拟环境
python -m venv venv
source venv/bin/activate
pip install -r requirements.txt
```

## 🧪 测试问题

### 测试失败

**问题:** CI/CD 中测试失败但本地通过

**解决方案:**
1. 检查 Python/Node 版本是否一致
2. 确认依赖版本相同
3. 检查环境变量差异

```bash
# 本地重现 CI 环境
python --version
pip list > local-requirements.txt
```

### 覆盖率报告不生成

**问题:** 覆盖率报告缺失

**解决方案:**
```bash
# 确保安装了 pytest-cov
pip install pytest-cov

# 运行测试时添加覆盖率选项
pytest --cov=. --cov-report=xml
```

## 🌐 网络问题

### API 超时

**问题:** Claude API 请求超时

**解决方案:**
1. 检查网络连接
2. 尝试增加超时时间
3. 检查是否有防火墙限制

## 📞 仍然有问题？

如果以上方案都无法解决问题：

1. 查看日志文件获取详细错误信息
2. 在团队频道寻求帮助
3. 提交 Issue 并附上错误日志

### 收集诊断信息

```bash
# 系统信息
uname -a
python --version
node --version

# 配置状态
./validate.sh

# 最近的日志
tail -100 logs/*.log
```
