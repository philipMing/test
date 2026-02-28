# 最佳实践

团队开发和 Claude Code 使用的最佳实践指南。

## 📝 代码规范

### 命名约定

**Python:**
```python
# 类名 - PascalCase
class UserService:
    pass

# 函数/变量 - snake_case
def get_user_data():
    user_name = "example"

# 常量 - UPPER_CASE
MAX_RETRIES = 3
```

**JavaScript/TypeScript:**
```typescript
// 类名 - PascalCase
class UserService {}

// 函数/变量 - camelCase
function getUserData() {
    const userName = "example";
}

// 常量 - UPPER_CASE
const MAX_RETRIES = 3;
```

### 代码组织

1. **单一职责**: 每个函数/类只做一件事
2. **DRY 原则**: 避免重复代码
3. **适当注释**: 解释"为什么"，而不是"做什么"

## 🤖 Claude Code 使用技巧

### 编写有效的提示词

**好的提示词:**
```
请审查这个函数的代码，重点关注：
1. 潜在的空指针异常
2. 错误处理是否完善
3. 是否有性能优化空间

[代码]
```

**避免模糊的提示词:**
```
看看这个代码有什么问题
```

### 上下文管理

1. **提供足够的上下文**: 包括相关文件、依赖关系
2. **明确目标**: 说明你想要达到什么目的
3. **分步进行**: 复杂任务分解为多个步骤

### 代码审查

使用团队的代码审查提示词：

```bash
claude --system-prompt claude/system-prompts/code-review.md
```

审查时关注：
- 代码质量
- 安全性
- 性能
- 可维护性

## 🧪 测试最佳实践

### 测试结构

```python
def test_function_when_condition_then_expected_result():
    # Arrange - 准备测试数据
    input_data = create_test_data()
    expected = expected_result()
    
    # Act - 执行被测试的代码
    result = function_under_test(input_data)
    
    # Assert - 验证结果
    assert result == expected
```

### 测试覆盖率目标

- 单元测试：≥80%
- 关键模块：≥90%
- 集成测试：覆盖主要流程

### 测试命名

```python
# 好的测试名
def test_login_with_valid_credentials_returns_success():
def test_login_with_invalid_password_raises_error():

# 避免的测试名
def test1():
def test_login():  # 太模糊
```

## 🔒 安全实践

### 代码安全

1. **输入验证**: 永远不要信任用户输入
2. **参数化查询**: 防止 SQL 注入
3. **敏感信息**: 不要硬编码密钥和密码

### 依赖管理

```bash
# 定期更新依赖
pip list --outdated
npm outdated

# 检查安全漏洞
pip install safety
safety check

npm audit
```

## 📦 Git 工作流

### 提交规范

使用 Conventional Commits:

```
feat(auth): add user login endpoint
fix(api): resolve null pointer in user service
docs(readme): update installation instructions
refactor(core): simplify validation logic
test(auth): add login failure test cases
```

### 分支策略

```
main          - 生产环境代码
develop       - 开发分支
feature/*     - 新功能
bugfix/*      - Bug 修复
hotfix/*      - 紧急修复
```

### Pull Request 流程

1. 创建功能分支
2. 开发并编写测试
3. 运行本地检查 (`./validate.sh`)
4. 提交 PR
5. 等待 Claude Code 审查
6. 解决反馈
7. 合并

## 🚀 CI/CD

### 构建检查清单

- [ ] 所有测试通过
- [ ] 代码覆盖率达标
- [ ] 无 linting 错误
- [ ] 安全扫描通过
- [ ] 文档已更新

### 部署前检查

- [ ] 变更日志已更新
- [ ] 版本号已递增
- [ ] 回滚计划已准备
- [ ] 相关人员已通知

## 📚 持续学习

1. 定期回顾代码审查反馈
2. 学习团队分享的最佳实践
3. 关注行业新技术和工具
4. 参与代码审查，互相学习

---

**记住**: 最佳实践是指导，不是教条。根据具体情况灵活应用。
