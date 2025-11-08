# 扫雷 MVP 实现计划

## 项目概述
实现一个简单的扫雷游戏 MVP 版本，支持 iOS 和 macOS 平台。

## 任务状态：进行中

### 已完成的工作

#### 1. 数据模型层 ✅
- **GameState.swift**: 游戏状态枚举（playing, won, lost）
- **Cell.swift**: 单元格数据模型（地雷、翻开状态、旗帜、周围地雷数）
- **GameModel.swift**: 核心游戏逻辑
  - 9×9 网格，10 个地雷
  - Fisher-Yates 洗牌算法随机放置地雷
  - BFS 自动展开空白区域
  - 胜利/失败判定

#### 2. 场景渲染层 ✅
- **GameScene.swift**: 完全重写，实现扫雷游戏 UI
  - 网格渲染（9×9 单元格）
  - 数字颜色映射（1-8 不同颜色）
  - 状态标签和重新开始按钮
  - 自适应单元格尺寸
  - iOS 触摸事件处理（单击翻开，双击标记）
  - macOS 鼠标事件处理（左键翻开，右键标记）

### 当前问题

**编译错误**: 新创建的 Model 文件还没有添加到 Xcode 项目配置中

**错误信息**:
```
/Users/liqiang/appplayground/Minesweeper/Minesweeper Shared/GameScene.swift:18:29: error: cannot find 'GameModel' in scope
    private var gameModel = GameModel()
                            ^~~~~~~~~
```

### 解决方案

需要将以下文件添加到 Xcode 项目的两个 target（iOS 和 macOS）:
- `Minesweeper Shared/Models/GameState.swift`
- `Minesweeper Shared/Models/Cell.swift`
- `Minesweeper Shared/Models/GameModel.swift`

**操作步骤**:
1. 在 Xcode 中打开 Minesweeper.xcodeproj
2. 右键点击 "Minesweeper Shared" 文件夹
3. 选择 "Add Files to Minesweeper..."
4. 选中 Models 文件夹中的 3 个 Swift 文件
5. 确保勾选 "Copy items if needed" 和两个 target（Minesweeper iOS, Minesweeper macOS）
6. 点击 "Add"

### 待完成任务

- [ ] 将 Model 文件添加到 Xcode 项目
- [ ] 验证 iOS 版本编译成功
- [ ] 验证 macOS 版本编译成功
- [ ] 功能测试：翻开格子
- [ ] 功能测试：标记旗帜
- [ ] 功能测试：自动展开空白区域
- [ ] 功能测试：胜利判定
- [ ] 功能测试：失败判定
- [ ] 功能测试：重新开始

## 技术亮点

### SOLID 原则应用
- **单一职责**: GameModel 只管理逻辑，GameScene 只管理渲染
- **开闭原则**: 可轻松扩展难度级别，无需修改核心逻辑
- **依赖倒置**: GameScene 依赖抽象的 GameModel，而非具体实现

### DRY 原则
- 坐标转换方法统一封装
- 颜色配置集中管理
- 平台差异通过条件编译处理

### KISS 原则
- 简洁的数据结构（Cell 结构体）
- 直观的方法命名
- 最小化的类层次结构

## 文件清单

### 新增文件（3 个）
```
Minesweeper Shared/Models/
├── GameState.swift       (16 行)
├── Cell.swift           (25 行)
└── GameModel.swift      (215 行)
```

### 修改文件（1 个）
```
Minesweeper Shared/GameScene.swift  (304 行，完全重写)
```

## 代码统计
- 总代码行数：~560 行
- 核心逻辑：~215 行
- 渲染和交互：~304 行
- 数据模型：~41 行
