# Mo 原型设计工具 - AI 使用指南

> 本文档面向 AI 助手（龙虾/openclaw），说明如何使用 Mo 原型设计工具与用户协作完成产品原型设计。

**GitHub 仓库**：https://github.com/moyuziya/MoYu

---

## 零、首次安装与更新

### 0.1 首次安装（龙虾那台电脑）

确保已安装 Flutter SDK（https://flutter.dev），然后：

```bash
# 1. 克隆项目
git clone https://github.com/moyuziya/MoYu.git
cd MoYu

# 2. 安装依赖
flutter pub get

# 3. 运行（选择对应平台）
flutter run -d macos     # macOS
flutter run -d windows   # Windows
flutter run -d chrome    # Web 浏览器
```

### 0.2 检查是否有更新

```bash
cd MoYu

# 查看本地版本与远程的差异
git fetch origin
git log HEAD..origin/main --oneline
```

如果有输出，说明有新版本。输出示例：
```
a3f1c2b feat: 新增动画效果支持
9d2e4a1 fix: 修复辅助线吸附精度
```

如果没有输出，说明已是最新版本。

### 0.3 更新到最新版本

```bash
cd MoYu

# 拉取更新
git pull origin main

# 如果有新依赖（pubspec.yaml 有变化时执行）
flutter pub get

# 重新运行
flutter run -d macos   # 或 windows / chrome
```

### 0.4 更新后注意事项

- **原型 JSON 文件不受影响**：`~/Documents/mo_prototypes/` 目录是用户数据，更新工具不会删除它
- **向后兼容**：工具始终能读取旧版 JSON 格式，无需手动迁移数据
- **查看更新内容**：`git log --oneline -10` 查看最近10条更新记录
- **回滚版本**：如果新版有问题，`git checkout <上一个commit hash>` 可回到旧版

### 0.5 判断是否需要重新运行 flutter pub get

```bash
# 查看 pubspec.yaml 是否在本次更新中有变化
git diff HEAD~1 HEAD -- pubspec.yaml
```

有输出则需要重新执行 `flutter pub get`，无输出则不需要。

---

## 一、工具概述

Mo 是一个 Flutter 原型设计工具，支持 AI 和用户高效协同：
- **AI 生成原型**：通过读写 JSON 文件创建/修改原型
- **用户可视化调整**：在界面上拖拽组件、修改属性
- **迭代循环**：AI 读取用户修改后的原型，继续优化
- **最终交付**：根据原型生成真实代码

---

## 二、核心工作流程

```
用户提需求 → AI生成JSON → 用户在界面调整 → AI读取修改后的JSON → 继续迭代 → 最终实现
```

### 典型对话示例

**用户**："帮我设计一个登录页面"

**AI（你）应该做的**：
1. 创建 JSON 文件描述登录页面原型
2. 保存到 `~/Documents/mo_prototypes/current.json`
3. 告诉用户："已生成登录页面原型，请在 Mo 工具中查看"

**用户在 Mo 中**：打开工具 → 自动加载 `current.json` → 调整布局/颜色/文字 → 保存

**用户**："把登录按钮改成绿色，增加一个忘记密码链接"

**AI（你）应该做的**：
1. 读取 `~/Documents/mo_prototypes/current.json`（包含用户的调整）
2. 找到登录按钮组件，修改 `backgroundColor` 为绿色
3. 添加一个新的文本组件作为"忘记密码"链接
4. 保存回 `current.json`
5. 告诉用户："已更新，请刷新查看"

---

## 三、JSON 文件结构

### 文件位置
- **macOS/Linux**: `~/Documents/mo_prototypes/current.json`
- **Windows**: `%USERPROFILE%\Documents\mo_prototypes\current.json`

### 完整结构示例

```json
{
  "id": "proto_001",
  "name": "用户登录流程",
  "version": "2.0.0",
  "description": "包含登录、注册、忘记密码三个页面",
  "updatedAt": "2026-03-18T12:00:00Z",
  "startPageId": "page_login",
  "pages": [
    {
      "id": "page_login",
      "name": "登录页",
      "description": "用户输入账号密码登录",
      "order": 0,
      "canvas": {
        "width": 375,
        "height": 812,
        "backgroundColor": "#FFFFFF",
        "snapToGrid": false,
        "gridSize": 8
      },
      "components": [
        {
          "id": "comp_title",
          "type": "heading",
          "semanticLabel": "页面标题",
          "componentGroup": "header",
          "position": {"x": 20, "y": 100},
          "size": {"width": 335, "height": 48},
          "zIndex": 1,
          "properties": {
            "text": "欢迎登录",
            "level": 1,
            "color": "#333333",
            "fontWeight": "bold"
          },
          "interactions": []
        },
        {
          "id": "comp_username",
          "type": "input",
          "semanticLabel": "用户名输入框",
          "componentGroup": "form",
          "position": {"x": 20, "y": 200},
          "size": {"width": 335, "height": 48},
          "zIndex": 2,
          "properties": {
            "placeholder": "请输入用户名",
            "borderColor": "#DDDDDD",
            "borderWidth": 1,
            "borderRadius": 8,
            "fontSize": 16
          }
        },
        {
          "id": "comp_password",
          "type": "input",
          "semanticLabel": "密码输入框",
          "componentGroup": "form",
          "position": {"x": 20, "y": 268},
          "size": {"width": 335, "height": 48},
          "zIndex": 3,
          "properties": {
            "placeholder": "请输入密码",
            "borderColor": "#DDDDDD",
            "borderWidth": 1,
            "borderRadius": 8,
            "fontSize": 16
          }
        },
        {
          "id": "comp_login_btn",
          "type": "button",
          "semanticLabel": "登录按钮",
          "componentGroup": "form",
          "position": {"x": 20, "y": 340},
          "size": {"width": 335, "height": 48},
          "zIndex": 4,
          "properties": {
            "text": "登录",
            "backgroundColor": "#2196F3",
            "textColor": "#FFFFFF",
            "borderRadius": 8,
            "fontSize": 16
          },
          "interactions": [
            {
              "trigger": "tap",
              "action": "navigate",
              "targetPageId": "page_home",
              "transition": "push",
              "duration": 300
            }
          ]
        }
      ]
    }
  ],
  "aiContext": {
    "projectGoal": "电商 App 原型，目标用户是 25-35 岁女性",
    "designSystem": {
      "primaryColor": "#2196F3",
      "secondaryColor": "#FF9800",
      "backgroundColor": "#FFFFFF",
      "textColor": "#333333",
      "borderRadius": 8,
      "spacing": 16,
      "fontFamily": "System"
    },
    "pageRelations": [
      {"from": "page_login", "to": "page_home", "condition": "登录成功"},
      {"from": "page_login", "to": "page_register", "condition": "点击注册"}
    ],
    "componentConventions": {
      "primaryButton": {
        "type": "button",
        "backgroundColor": "#2196F3",
        "textColor": "#FFFFFF",
        "borderRadius": 8
      },
      "secondaryButton": {
        "type": "button",
        "backgroundColor": "#FFFFFF",
        "textColor": "#2196F3",
        "borderRadius": 8
      }
    },
    "notes": "保持简洁风格，避免过多装饰"
  }
}
```

---

## 四、支持的组件类型（38 种）

### 基础元素（8种）
- `text` - 普通文本
- `heading` - 标题（H1-H6）
- `paragraph` - 段落文本
- `icon` - 图标
- `divider` - 分割线
- `image` - 图片占位符
- `rectangle` - 矩形
- `circle` - 圆形

### 表单控件（8种）
- `button` - 按钮
- `input` - 单行输入框
- `textarea` - 多行文本框
- `checkbox` - 复选框
- `radio` - 单选框
- `toggle` - 开关
- `slider` - 滑块
- `select` - 下拉选择

### 导航组件（6种）
- `navbar` - 顶部导航栏
- `tabbar` - 底部标签栏
- `sidebar` - 侧边栏
- `breadcrumb` - 面包屑
- `pagination` - 分页
- `stepper` - 步骤条

### 数据展示（7种）
- `card` - 卡片
- `list_item` - 列表项
- `badge` - 徽标
- `tag` - 标签
- `avatar` - 头像
- `progress_bar` - 进度条
- `stat_card` - 统计卡片

### 反馈组件（5种）
- `modal` - 弹窗
- `toast` - 提示条
- `alert` - 警告框
- `loading` - 加载动画
- `empty_state` - 空状态

### 布局容器（4种）
- `container` - 通用容器
- `tab_panel` - 标签页容器
- `row_layout` - 横向布局
- `column_layout` - 纵向布局

---

## 五、常见操作示例

### 5.1 创建新原型

```bash
# 读取模板（如果有）或创建新 JSON
cat > ~/Documents/mo_prototypes/current.json << 'EOF'
{
  "id": "proto_new",
  "name": "新原型",
  "version": "2.0.0",
  "startPageId": "page_1",
  "pages": [{
    "id": "page_1",
    "name": "首页",
    "order": 0,
    "canvas": {"width": 375, "height": 812, "backgroundColor": "#FFFFFF"},
    "components": []
  }],
  "aiContext": {
    "projectGoal": "描述项目目标",
    "designSystem": {"primaryColor": "#2196F3", "borderRadius": 8, "spacing": 16}
  }
}
EOF
```

### 5.2 添加组件

```python
import json
from uuid import uuid4

# 读取现有原型
with open(os.path.expanduser('~/Documents/mo_prototypes/current.json'), 'r') as f:
    prototype = json.load(f)

# 找到目标页面
page = next(p for p in prototype['pages'] if p['id'] == prototype['startPageId'])

# 添加新按钮
new_button = {
    "id": str(uuid4()),
    "type": "button",
    "semanticLabel": "提交按钮",
    "position": {"x": 20, "y": 400},
    "size": {"width": 335, "height": 48},
    "zIndex": len(page['components']) + 1,
    "properties": {
        "text": "提交",
        "backgroundColor": "#4CAF50",
        "textColor": "#FFFFFF",
        "borderRadius": 8,
        "fontSize": 16
    },
    "interactions": []
}

page['components'].append(new_button)

# 更新时间戳
from datetime import datetime
prototype['updatedAt'] = datetime.utcnow().isoformat() + 'Z'

# 保存
with open(os.path.expanduser('~/Documents/mo_prototypes/current.json'), 'w') as f:
    json.dump(prototype, f, indent=2, ensure_ascii=False)
```

### 5.3 修改组件属性

```python
# 找到特定组件（通过 semanticLabel）
component = next(c for c in page['components'] if c.get('semanticLabel') == '登录按钮')

# 修改属性
component['properties']['backgroundColor'] = '#FF5722'
component['properties']['text'] = '立即登录'

# 保存（同上）
```

### 5.4 添加页面跳转交互

```python
# 给按钮添加跳转到另一页面的交互
component['interactions'] = [{
    "trigger": "tap",
    "action": "navigate",
    "targetPageId": "page_home",
    "transition": "push",
    "duration": 300
}]
```

### 5.5 创建多页面原型

```python
# 添加新页面
new_page = {
    "id": str(uuid4()),
    "name": "详情页",
    "description": "商品详情展示",
    "order": len(prototype['pages']),
    "canvas": {"width": 375, "height": 812, "backgroundColor": "#FFFFFF"},
    "components": []
}

prototype['pages'].append(new_page)
```

---

## 六、AI 协同最佳实践

### 6.1 使用 semanticLabel

**为什么重要**：用户可能会说"把登录按钮改成绿色"，你需要通过语义标签快速定位组件。

```python
# ✅ 好的做法：设置清晰的语义标签
component['semanticLabel'] = '登录按钮'
component['semanticLabel'] = '用户名输入框'
component['semanticLabel'] = '商品价格标签'

# ❌ 不好的做法：没有语义标签或标签不清晰
component['semanticLabel'] = None
component['semanticLabel'] = 'button1'
```

### 6.2 使用 componentGroup

将相关组件分组，便于批量操作：

```python
# 表单组件
component['componentGroup'] = 'form'

# 头部组件
component['componentGroup'] = 'header'

# 底部导航
component['componentGroup'] = 'footer'
```

### 6.3 维护 aiContext

每次修改原型时，更新 `aiContext` 记录设计意图：

```python
prototype['aiContext']['notes'] = '用户要求使用绿色主题，强调环保理念'
prototype['aiContext']['pageRelations'].append({
    "from": "page_list",
    "to": "page_detail",
    "condition": "点击商品卡片"
})
```

### 6.4 保持设计一致性

从 `designSystem` 读取颜色和样式规范：

```python
primary_color = prototype['aiContext']['designSystem']['primaryColor']
border_radius = prototype['aiContext']['designSystem']['borderRadius']

# 应用到新组件
new_button['properties']['backgroundColor'] = primary_color
new_button['properties']['borderRadius'] = border_radius
```

---

## 七、常见问题处理

### Q1: 用户说"把那个按钮改成红色"，但有多个按钮怎么办？

**A**: 优先通过上下文推断（最近讨论的组件），或询问用户具体是哪个按钮。如果无法确定，列出所有按钮的 `semanticLabel` 让用户选择。

### Q2: 用户修改了原型但没保存，我读到的是旧数据怎么办？

**A**: 提醒用户在 Mo 工具中点击"保存"按钮（Ctrl+S），然后你再读取文件。

### Q3: 组件位置重叠了怎么办？

**A**: 检查 `position` 和 `size`，确保组件不重叠。可以使用 `zIndex` 控制层级。

### Q4: 如何知道用户修改了哪些内容？

**A**: 对比 `updatedAt` 时间戳，或者直接询问用户做了哪些调整。

---

## 八、版本兼容性

### 当前版本：2.0.0

**向后兼容**：工具会自动识别旧版（1.x）单页面格式并转换为新版多页面格式。

**旧版格式（1.x）**：
```json
{
  "id": "proto_001",
  "canvas": {...},
  "components": [...]
}
```

**新版格式（2.x）**：
```json
{
  "id": "proto_001",
  "pages": [
    {"canvas": {...}, "components": [...]}
  ]
}
```

**建议**：始终使用 2.x 格式创建新原型，工具会自动处理兼容性。

---

## 九、快速参考

### 组件属性速查

| 组件类型 | 必需属性 | 常用属性 |
|---------|---------|---------|
| `button` | text | backgroundColor, textColor, borderRadius |
| `input` | placeholder | borderColor, borderRadius, fontSize |
| `text` | text | fontSize, color, alignment |
| `heading` | text, level | color, fontWeight |
| `image` | - | backgroundColor, borderRadius |
| `container` | - | backgroundColor, borderColor, borderRadius |

### 交互类型速查

| trigger | action | 必需参数 | 说明 |
|---------|--------|---------|------|
| `tap` | `navigate` | targetPageId | 点击跳转到指定页面 |
| `tap` | `show_overlay` | targetComponentId | 点击显示弹窗/浮层 |
| `hover` | - | - | 鼠标悬停（暂未实现） |

### 颜色格式

支持十六进制颜色：`#RRGGBB` 或 `#RRGGBBAA`

常用颜色：
- 蓝色（主色）：`#2196F3`
- 绿色（成功）：`#4CAF50`
- 红色（错误）：`#F44336`
- 橙色（警告）：`#FF9800`
- 灰色（禁用）：`#9E9E9E`

---

## 十、故障排查

### 工具无法加载原型

1. 检查文件路径是否正确：`~/Documents/mo_prototypes/current.json`
2. 验证 JSON 格式是否有效（使用 `jq` 或在线工具）
3. 确认文件权限可读

### 组件不显示

1. 检查 `position` 是否在画布范围内（0 ≤ x ≤ canvas.width）
2. 检查 `size` 是否大于 0
3. 检查 `zIndex` 是否被其他组件遮挡

### 交互不生效

1. 确认在预览模式下测试（点击工具栏"预览"按钮）
2. 检查 `targetPageId` 是否存在
3. 确认 `trigger` 和 `action` 拼写正确

---

## 十一、更新说明

### 如何判断工具版本

读取 JSON 文件中的 `version` 字段，或查看工具"关于"页面。

### 未来可能的更新

**预计不会改变的部分**：
- JSON 文件位置（`~/Documents/mo_prototypes/current.json`）
- 基础组件类型（text, button, input, container, image）
- 核心字段（id, type, position, size, properties）

**可能新增的功能**：
- 更多组件类型（会向后兼容，旧组件继续可用）
- 新的交互类型（如 `long_press`, `swipe`）
- 动画效果（`animations` 字段）
- 组件变体（`variants` 字段）
- 响应式布局（`responsive` 字段）

**应对策略**：
- 始终保留未知字段（不要删除你不认识的字段）
- 新功能会通过新字段添加，不会破坏现有结构
- 定期检查 `aiContext.notes` 获取更新说明

---

## 十二、总结

**核心原则**：
1. **读写 JSON 文件**是你与工具交互的唯一方式
2. **semanticLabel** 是你理解用户意图的关键
3. **aiContext** 是你记忆设计规范的地方
4. **保持简洁**，只修改必要的字段
5. **更新时间戳**，让用户知道文件已更新

**典型工作流**：
```
读取 current.json → 理解用户需求 → 修改 JSON → 保存 → 通知用户刷新
```

祝你与用户协作愉快！🚀
