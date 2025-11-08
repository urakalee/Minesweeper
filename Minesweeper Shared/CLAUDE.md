[根目录](../CLAUDE.md) > **Minesweeper Shared**

# Minesweeper Shared - 共享代码模块

## 变更记录 (Changelog)

### 2025-11-08 09:48:02 - 初始化文档
- 创建共享模块文档
- 分析游戏场景代码结构
- 识别核心组件和资源

## 模块职责

共享代码模块是整个扫雷游戏的核心，包含：
- 🎮 游戏场景管理和渲染逻辑
- 🎨 跨平台资源和素材管理
- ⚡ 游戏动画和交互效果定义
- 🔄 平台无关的游戏核心逻辑

## 入口与启动

**主入口:** `GameScene.swift`
- 类名: `GameScene` (继承自 `SKScene`)
- 工厂方法: `GameScene.newGameScene()` - 加载场景文件并配置
- 生命周期: `didMove(to view: SKView)` 触发场景初始化

**启动流程:**
1. 从 `GameScene.sks` 文件加载场景定义
2. 设置缩放模式为 `aspectFill`
3. 执行 `setUpScene()` 初始化 UI 元素
4. 开始游戏循环 (`update` 方法)

## 对外接口

### 主要类和方法
```swift
class GameScene: SKScene {
    // 工厂方法 - 创建新游戏场景
    class func newGameScene() -> GameScene

    // 场景初始化
    func setUpScene()

    // 创建旋转动画节点
    func makeSpinny(at pos: CGPoint, color: SKColor)

    // 游戏循环更新
    override func update(_ currentTime: TimeInterval)
}
```

### 平台特定扩展
- **iOS/tvOS 扩展**: 触摸事件处理 (`touchesBegan`, `touchesMoved`, `touchesEnded`)
- **macOS 扩展**: 鼠标事件处理 (`mouseDown`, `mouseDragged`, `mouseUp`)

## 关键依赖与配置

### 框架依赖
- `SpriteKit`: 2D 游戏引擎和场景管理
- `Foundation`: 基础 Swift 类型和工具

### 资源配置
- **Assets.xcassets**: 应用图标和颜色资源
  - `AppIcon.appiconset`: 应用图标定义
  - `AccentColor.colorset`: 主题强调色
- **GameScene.sks**: SpriteKit 场景编辑器文件
- **Actions.sks**: 预定义的 SpriteKit 动画动作

### 编译条件
```swift
#if os(iOS) || os(tvOS)  // 触摸设备
#if os(OSX)              // macOS 鼠标设备
```

## 数据模型

### 当前实现的节点类型
- **SKLabelNode** (`label`): 显示文本标签 ("helloLabel")
- **SKShapeNode** (`spinnyNode`): 可旋转的方形节点，用于交互反馈

### 节点属性配置
```swift
// 旋转节点配置
let w = (self.size.width + self.size.height) * 0.05
spinnyNode = SKShapeNode.init(rectOf: CGSize(w, w), cornerRadius: w * 0.3)
spinnyNode.lineWidth = 4.0
```

### 动画系统
- **淡入动画**: `SKAction.fadeIn(withDuration: 2.0)`
- **旋转动画**: `SKAction.rotate(byAngle: CGFloat(Double.pi), duration: 1)`
- **脉冲动画**: 从 Actions.sks 文件加载的 "Pulse" 动作
- **序列动画**: 等待 → 淡出 → 移除的组合动画

## 测试与质量

**当前测试状态:** ❌ 无单元测试覆盖

**建议测试策略:**
```swift
// 场景创建测试
func testGameSceneCreation()

// 节点初始化测试
func testNodeSetup()

// 交互响应测试
func testTouchInteraction()

// 动画系统测试
func testAnimationSystem()
```

**代码质量工具:** 使用 Xcode 内置的 Swift 静态分析

## 常见问题 (FAQ)

**Q: 为什么使用条件编译来分别处理触摸和鼠标事件？**
A: 因为 iOS 和 macOS 的输入系统不同，iOS 使用 UITouch，macOS 使用 NSEvent，条件编译确保代码在不同平台上正确编译。

**Q: GameScene.sks 文件的作用是什么？**
A: 这是 SpriteKit 场景编辑器生成的文件，定义了场景的初始布局、节点层次和属性配置。

**Q: makeSpinny 方法的设计目的是什么？**
A: 这是一个演示方法，在用户交互位置创建旋转的彩色方块，展示 SpriteKit 的节点创建和动画功能。

## 相关文件清单

### 核心代码文件
- `GameScene.swift` - 主游戏场景类 (125 行)

### 资源文件
- `GameScene.sks` - 场景布局定义
- `Actions.sks` - 预定义动画动作
- `Assets.xcassets/` - 图像和颜色资源目录
  - `AppIcon.appiconset/Contents.json` - 应用图标配置
  - `AccentColor.colorset/Contents.json` - 主题色配置
  - `Contents.json` - 资源目录配置

### 开发改进建议
1. **扩展游戏逻辑**: 当前只是一个演示场景，需要添加真正的扫雷游戏逻辑
2. **资源优化**: 添加扫雷游戏特定的图像资源（地雷、数字、旗帜等）
3. **状态管理**: 引入游戏状态机（开始、进行中、胜利、失败）
4. **数据结构**: 添加扫雷网格数据模型和算法
5. **音效支持**: 考虑添加 AVAudioEngine 支持游戏音效