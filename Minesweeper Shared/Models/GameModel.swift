//
//  GameModel.swift
//  Minesweeper
//
//  扫雷游戏核心逻辑引擎
//  使用方法：
//  let game = GameModel()
//  game.revealCell(row: 0, col: 0)  // 翻开格子
//  game.toggleFlag(row: 1, col: 1)  // 标记/取消旗帜
//  game.reset()                      // 重新开始
//

import Foundation

/// 扫雷游戏模型 - 管理游戏状态和逻辑
class GameModel {
    // MARK: - 属性

    let rows: Int = 9
    let cols: Int = 9
    let minesCount: Int = 10

    var grid: [[Cell]] = []
    var gameState: GameState = .playing
    var revealedCount: Int = 0  // 已翻开的非地雷格子数

    // MARK: - 初始化

    init() {
        reset()
    }

    /// 重置游戏
    func reset() {
        // 初始化空网格
        grid = Array(repeating: Array(repeating: Cell(), count: cols), count: rows)
        gameState = .playing
        revealedCount = 0

        // 放置地雷
        placeMines()

        // 计算每个格子周围的地雷数
        calculateNeighborMines()
    }

    // MARK: - 地雷布局

    /// 使用 Fisher-Yates 洗牌算法随机放置地雷
    private func placeMines() {
        var positions: [(Int, Int)] = []

        // 生成所有可能的位置
        for row in 0..<rows {
            for col in 0..<cols {
                positions.append((row, col))
            }
        }

        // Fisher-Yates 洗牌
        positions.shuffle()

        // 取前 minesCount 个位置放置地雷
        for i in 0..<minesCount {
            let (row, col) = positions[i]
            grid[row][col].isMine = true
        }
    }

    /// 计算每个格子周围的地雷数量
    private func calculateNeighborMines() {
        for row in 0..<rows {
            for col in 0..<cols {
                if !grid[row][col].isMine {
                    grid[row][col].neighborMines = countAdjacentMines(row: row, col: col)
                }
            }
        }
    }

    /// 计算指定位置周围的地雷数量
    private func countAdjacentMines(row: Int, col: Int) -> Int {
        var count = 0

        // 检查 8 个相邻方向
        for dr in -1...1 {
            for dc in -1...1 {
                if dr == 0 && dc == 0 { continue }  // 跳过自己

                let newRow = row + dr
                let newCol = col + dc

                if isValidPosition(row: newRow, col: newCol) && grid[newRow][newCol].isMine {
                    count += 1
                }
            }
        }

        return count
    }

    // MARK: - 游戏操作

    /// 翻开指定位置的格子
    func revealCell(row: Int, col: Int) {
        // 游戏已结束，不允许操作
        guard gameState == .playing else { return }

        // 位置无效
        guard isValidPosition(row: row, col: col) else { return }

        // 已经翻开或被标记，不能翻开
        guard !grid[row][col].isRevealed && !grid[row][col].isFlagged else { return }

        // 翻开格子
        grid[row][col].isRevealed = true

        // 踩到地雷，游戏失败
        if grid[row][col].isMine {
            gameState = .lost
            revealAllMines()
            return
        }

        // 增加已翻开计数
        revealedCount += 1

        // 如果周围没有地雷，自动展开相邻区域 (BFS)
        if grid[row][col].neighborMines == 0 {
            autoRevealAdjacentCells(row: row, col: col)
        }

        // 检查是否胜利
        checkWinCondition()
    }

    /// 切换旗帜标记
    func toggleFlag(row: Int, col: Int) {
        // 游戏已结束，不允许操作
        guard gameState == .playing else { return }

        // 位置无效
        guard isValidPosition(row: row, col: col) else { return }

        // 已翻开的格子不能标记
        guard !grid[row][col].isRevealed else { return }

        // 切换旗帜状态
        grid[row][col].isFlagged.toggle()
    }

    /// 自动展开相邻的空白区域（BFS 广度优先搜索）
    private func autoRevealAdjacentCells(row: Int, col: Int) {
        var queue: [(Int, Int)] = [(row, col)]
        var visited: Set<String> = ["\(row),\(col)"]

        while !queue.isEmpty {
            let (currentRow, currentCol) = queue.removeFirst()

            // 检查 8 个相邻方向
            for dr in -1...1 {
                for dc in -1...1 {
                    if dr == 0 && dc == 0 { continue }

                    let newRow = currentRow + dr
                    let newCol = currentCol + dc
                    let key = "\(newRow),\(newCol)"

                    // 检查有效性和是否已访问
                    guard isValidPosition(row: newRow, col: newCol),
                          !visited.contains(key),
                          !grid[newRow][newCol].isRevealed,
                          !grid[newRow][newCol].isFlagged,
                          !grid[newRow][newCol].isMine else {
                        continue
                    }

                    // 标记为已访问
                    visited.insert(key)

                    // 翻开格子
                    grid[newRow][newCol].isRevealed = true
                    revealedCount += 1

                    // 如果周围也没有地雷，加入队列继续展开
                    if grid[newRow][newCol].neighborMines == 0 {
                        queue.append((newRow, newCol))
                    }
                }
            }
        }
    }

    /// 检查胜利条件（所有非地雷格子都已翻开）
    private func checkWinCondition() {
        let totalNonMineCells = rows * cols - minesCount
        if revealedCount == totalNonMineCells {
            gameState = .won
        }
    }

    /// 失败时显示所有地雷
    private func revealAllMines() {
        for row in 0..<rows {
            for col in 0..<cols {
                if grid[row][col].isMine {
                    grid[row][col].isRevealed = true
                }
            }
        }
    }

    // MARK: - 工具方法

    /// 检查位置是否在网格范围内
    private func isValidPosition(row: Int, col: Int) -> Bool {
        return row >= 0 && row < rows && col >= 0 && col < cols
    }
}
