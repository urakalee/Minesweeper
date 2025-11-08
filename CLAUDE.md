# Minesweeper 扫雷游戏

## 变更记录 (Changelog)

### 2025-11-08 09:48:02 - 初始化 AI 上下文
- 创建项目架构文档
- 识别并分析 3 个主要模块（共享代码、iOS、macOS）
- 生成 Mermaid 结构图
- 为各模块添加导航面包屑

## 项目愿景

这是一个基于 SpriteKit 的跨平台扫雷游戏，支持 iOS 和 macOS 双平台。项目采用 Swift 语言开发，使用 Xcode 项目管理，通过共享代码层实现跨平台复用。

## 架构总览

项目采用三层架构设计：
- **共享代码层** (`Minesweeper Shared`): 包含核心游戏逻辑、场景和资源
- **iOS 应用层** (`Minesweeper iOS`): iOS 平台特定的应用入口和控制器
- **macOS 应用层** (`Minesweeper macOS`): macOS 平台特定的应用入口和控制器

**技术栈:**
- 语言: Swift 5.0
- UI 框架: SpriteKit (游戏引擎)
- 平台: iOS 26.1+, macOS 15.6+
- 构建工具: Xcode 26.1
- Bundle ID: me.urakalee.Minesweeper

## 模块结构图

```mermaid
graph TD
    A["📱 Minesweeper 项目"] --> B["🔄 Minesweeper Shared"];
    A --> C["📱 Minesweeper iOS"];
    A --> D["💻 Minesweeper macOS"];

    B --> B1["🎮 GameScene.swift"];
    B --> B2["🎨 Assets.xcassets"];
    B --> B3["📋 GameScene.sks"];
    B --> B4["⚡ Actions.sks"];

    C --> C1["📲 AppDelegate.swift"];
    C --> C2["🎮 GameViewController.swift"];
    C --> C3["📱 UI Storyboards"];

    D --> D1["💻 AppDelegate.swift"];
    D --> D2["🎮 GameViewController.swift"];
    D --> D3["💻 UI Storyboards"];

    click B "./Minesweeper Shared/CLAUDE.md" "查看共享模块文档"
    click C "./Minesweeper iOS/CLAUDE.md" "查看 iOS 模块文档"
    click D "./Minesweeper macOS/CLAUDE.md" "查看 macOS 模块文档"
```

## 模块索引

| 模块名 | 路径 | 职责 | 语言 | 入口文件 |
|--------|------|------|------|----------|
| 共享代码 | `Minesweeper Shared/` | 游戏核心逻辑、场景管理、资源定义 | Swift | `GameScene.swift` |
| iOS 应用 | `Minesweeper iOS/` | iOS 平台应用入口和平台特定功能 | Swift | `AppDelegate.swift` |
| macOS 应用 | `Minesweeper macOS/` | macOS 平台应用入口和平台特定功能 | Swift | `AppDelegate.swift` |

## 运行与开发

### 环境要求
- Xcode 26.1 或更高版本
- iOS 26.1+ 或 macOS 15.6+ 设备/模拟器
- Swift 5.0 支持

### 构建命令
```bash
# 打开 Xcode 项目
open Minesweeper.xcodeproj

# 使用 xcodebuild 构建 (命令行)
xcodebuild -project Minesweeper.xcodeproj -scheme "Minesweeper iOS" -configuration Debug
xcodebuild -project Minesweeper.xcodeproj -scheme "Minesweeper macOS" -configuration Debug
```

### 调试模式
- 项目默认开启 FPS 显示和节点计数
- 支持 Debug/Release 配置
- 启用 Swift 并发检查和调试信息

## 测试策略

**当前状态:** ⚠️ 项目目前没有配置单元测试或UI测试

**建议添加:**
- 游戏逻辑单元测试（扫雷核心算法）
- UI 测试（触摸/鼠标交互）
- 性能测试（SpriteKit 场景渲染）

## 编码规范

### Swift 代码规范
- 遵循 Swift API 设计指南
- 使用驼峰命名法
- 类名使用 PascalCase，变量使用 camelCase
- 启用严格的编译器警告

### 项目结构规范
- 共享代码优先：核心逻辑放在 Shared 模块
- 平台特定代码分离：UI 适配和生命周期管理分平台实现
- 资源统一管理：Assets.xcassets 集中管理图像资源

## AI 使用指引

### 代码修改建议
1. **游戏逻辑扩展**: 在 `GameScene.swift` 中添加扫雷核心算法
2. **UI 优化**: 改进触摸/鼠标交互体验
3. **跨平台适配**: 利用条件编译 (`#if os(iOS)`) 处理平台差异
4. **性能优化**: 优化 SpriteKit 节点管理和内存使用

### 架构改进方向
- 添加 Model-View-Controller 分层
- 引入状态管理（游戏状态、计分等）
- 添加数据持久化（游戏记录、设置）
- 考虑添加多人游戏支持

### 测试覆盖建议
- 优先添加核心游戏逻辑测试
- 使用 XCTest 框架进行单元测试
- 考虑使用 XCUITest 进行 UI 自动化测试