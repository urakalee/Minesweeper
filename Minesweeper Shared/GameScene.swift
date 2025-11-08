//
//  GameScene.swift
//  Minesweeper Shared
//
//  扫雷游戏场景 - 渲染和用户交互
//  使用方法：
//  let scene = GameScene.newGameScene()
//  scene.scaleMode = .aspectFill
//  skView.presentScene(scene)
//

import SpriteKit

class GameScene: SKScene {

    // MARK: - 属性

    private var gameModel = GameModel()
    private var cellSize: CGFloat = 40  // 单元格尺寸
    private var gridNode = SKNode()     // 网格容器
    private var cellNodes: [[SKSpriteNode]] = []  // 单元格节点数组
    private var statusLabel: SKLabelNode!
    private var restartButton: SKLabelNode!

    // 颜色配置
    private let unrevealedColor = SKColor(red: 0.8, green: 0.8, blue: 0.8, alpha: 1.0)
    private let revealedColor = SKColor.white
    private let borderColor = SKColor(red: 0.5, green: 0.5, blue: 0.5, alpha: 1.0)

    // 数字颜色映射
    private let numberColors: [SKColor] = [
        .clear,                                          // 0: 不显示
        SKColor(red: 0.0, green: 0.0, blue: 1.0, alpha: 1.0),   // 1: 蓝色
        SKColor(red: 0.0, green: 0.5, blue: 0.0, alpha: 1.0),   // 2: 绿色
        SKColor(red: 1.0, green: 0.0, blue: 0.0, alpha: 1.0),   // 3: 红色
        SKColor(red: 0.0, green: 0.0, blue: 0.5, alpha: 1.0),   // 4: 深蓝
        SKColor(red: 0.5, green: 0.0, blue: 0.0, alpha: 1.0),   // 5: 棕色
        SKColor(red: 0.0, green: 0.5, blue: 0.5, alpha: 1.0),   // 6: 青色
        SKColor(red: 0.0, green: 0.0, blue: 0.0, alpha: 1.0),   // 7: 黑色
        SKColor(red: 0.5, green: 0.5, blue: 0.5, alpha: 1.0)    // 8: 灰色
    ]

    // MARK: - 场景创建

    class func newGameScene() -> GameScene {
        // 创建场景
        let scene = GameScene(size: CGSize(width: 800, height: 900))
        scene.scaleMode = .aspectFill
        return scene
    }

    // MARK: - 生命周期

    override func didMove(to view: SKView) {
        setupGame()
    }

    // MARK: - 游戏初始化

    private func setupGame() {
        // 设置背景色
        backgroundColor = SKColor(red: 0.95, green: 0.95, blue: 0.95, alpha: 1.0)

        // 计算自适应单元格尺寸
        let availableWidth = size.width * 0.9
        let availableHeight = size.height * 0.7
        cellSize = min(availableWidth / CGFloat(gameModel.cols),
                      availableHeight / CGFloat(gameModel.rows))

        // 创建状态标签
        statusLabel = SKLabelNode(fontNamed: "Helvetica-Bold")
        statusLabel.fontSize = 32
        statusLabel.position = CGPoint(x: size.width / 2, y: size.height - 60)
        addChild(statusLabel)

        // 创建重新开始按钮
        restartButton = SKLabelNode(fontNamed: "Helvetica")
        restartButton.text = "🔄 重新开始"
        restartButton.fontSize = 24
        restartButton.position = CGPoint(x: size.width / 2, y: 50)
        restartButton.name = "restartButton"
        addChild(restartButton)

        // 创建网格
        createGrid()

        // 更新显示
        updateAllCells()
        updateStatusLabel()
    }

    // MARK: - 网格创建

    private func createGrid() {
        // 移除旧网格
        gridNode.removeFromParent()
        gridNode = SKNode()

        // 计算网格起始位置（居中）
        let gridWidth = CGFloat(gameModel.cols) * cellSize
        let gridHeight = CGFloat(gameModel.rows) * cellSize
        let startX = (size.width - gridWidth) / 2
        let startY = (size.height - gridHeight) / 2 + 50

        gridNode.position = CGPoint(x: startX, y: startY)
        addChild(gridNode)

        // 创建单元格节点
        cellNodes = []

        for row in 0..<gameModel.rows {
            var rowNodes: [SKSpriteNode] = []

            for col in 0..<gameModel.cols {
                // 创建单元格节点
                let cell = SKSpriteNode(color: unrevealedColor, size: CGSize(width: cellSize - 2, height: cellSize - 2))
                cell.position = cellPosition(row: row, col: col)
                cell.name = "cell_\(row)_\(col)"

                gridNode.addChild(cell)
                rowNodes.append(cell)
            }

            cellNodes.append(rowNodes)
        }
    }

    // MARK: - 显示更新

    /// 更新单个格子的显示
    private func updateCell(row: Int, col: Int) {
        guard row >= 0, row < gameModel.rows, col >= 0, col < gameModel.cols else { return }

        let cell = gameModel.grid[row][col]
        let node = cellNodes[row][col]

        // 移除旧的子节点（文本/图标）
        node.removeAllChildren()

        if cell.isRevealed {
            // 已翻开
            node.color = revealedColor

            if cell.isMine {
                // 显示地雷
                let mineLabel = SKLabelNode(text: "💣")
                mineLabel.fontSize = cellSize * 0.6
                mineLabel.verticalAlignmentMode = .center
                node.addChild(mineLabel)
            } else if cell.neighborMines > 0 {
                // 显示数字
                let numberLabel = SKLabelNode(text: "\(cell.neighborMines)")
                numberLabel.fontSize = cellSize * 0.6
                numberLabel.fontName = "Helvetica-Bold"
                numberLabel.fontColor = numberColors[cell.neighborMines]
                numberLabel.verticalAlignmentMode = .center
                node.addChild(numberLabel)
            }
        } else {
            // 未翻开
            node.color = unrevealedColor

            if cell.isFlagged {
                // 显示旗帜
                let flagLabel = SKLabelNode(text: "🚩")
                flagLabel.fontSize = cellSize * 0.6
                flagLabel.verticalAlignmentMode = .center
                node.addChild(flagLabel)
            }
        }
    }

    /// 更新所有格子
    private func updateAllCells() {
        for row in 0..<gameModel.rows {
            for col in 0..<gameModel.cols {
                updateCell(row: row, col: col)
            }
        }
    }

    /// 更新状态标签
    private func updateStatusLabel() {
        switch gameModel.gameState {
        case .playing:
            statusLabel.text = "扫雷游戏"
            statusLabel.fontColor = .black
        case .won:
            statusLabel.text = "🎉 胜利！"
            statusLabel.fontColor = SKColor(red: 0.0, green: 0.6, blue: 0.0, alpha: 1.0)
        case .lost:
            statusLabel.text = "💥 失败！"
            statusLabel.fontColor = .red
        }
    }

    // MARK: - 坐标转换

    /// 网格坐标转屏幕坐标
    private func cellPosition(row: Int, col: Int) -> CGPoint {
        let x = CGFloat(col) * cellSize + cellSize / 2
        let y = CGFloat(gameModel.rows - 1 - row) * cellSize + cellSize / 2
        return CGPoint(x: x, y: y)
    }

    /// 屏幕坐标转网格坐标
    private func gridCoordinates(for point: CGPoint) -> (row: Int, col: Int)? {
        // 转换到网格局部坐标
        let localPoint = gridNode.convert(point, from: self)

        let col = Int(localPoint.x / cellSize)
        let row = gameModel.rows - 1 - Int(localPoint.y / cellSize)

        // 检查有效性
        guard row >= 0, row < gameModel.rows, col >= 0, col < gameModel.cols else {
            return nil
        }

        return (row, col)
    }

    // MARK: - 游戏操作

    /// 处理左键点击（翻开格子）
    private func handleLeftClick(at point: CGPoint) {
        // 检查是否点击重新开始按钮
        let nodesAtPoint = nodes(at: point)
        if nodesAtPoint.contains(where: { $0.name == "restartButton" }) {
            restartGame()
            return
        }

        // 获取点击的格子坐标
        guard let (row, col) = gridCoordinates(for: point) else { return }

        // 翻开格子
        gameModel.revealCell(row: row, col: col)

        // 更新显示
        updateAllCells()
        updateStatusLabel()
    }

    /// 处理右键点击（标记旗帜）
    private func handleRightClick(at point: CGPoint) {
        // 获取点击的格子坐标
        guard let (row, col) = gridCoordinates(for: point) else { return }

        // 切换旗帜
        gameModel.toggleFlag(row: row, col: col)

        // 更新显示
        updateCell(row: row, col: col)
    }

    /// 重新开始游戏
    private func restartGame() {
        gameModel.reset()
        updateAllCells()
        updateStatusLabel()
    }
}

// MARK: - iOS/tvOS 触摸事件处理

#if os(iOS) || os(tvOS)
extension GameScene {

    override func touchesBegan(_ touches: Set<UITouch>, with event: UIEvent?) {
        guard let touch = touches.first else { return }
        let location = touch.location(in: self)

        // iOS 使用单击翻开，双击标记旗帜
        if touch.tapCount == 2 {
            handleRightClick(at: location)
        } else {
            handleLeftClick(at: location)
        }
    }

    // 支持长按标记旗帜的备选方案
    override func touchesEnded(_ touches: Set<UITouch>, with event: UIEvent?) {
        // 可以在这里添加长按检测逻辑
    }
}
#endif

// MARK: - macOS 鼠标事件处理

#if os(OSX)
extension GameScene {

    override func mouseDown(with event: NSEvent) {
        let location = event.location(in: self)
        handleLeftClick(at: location)
    }

    override func rightMouseDown(with event: NSEvent) {
        let location = event.location(in: self)
        handleRightClick(at: location)
    }
}
#endif
