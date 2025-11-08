//
//  Cell.swift
//  Minesweeper
//
//  单元格数据模型
//

import Foundation

/// 扫雷游戏单元格
struct Cell {
    var isMine: Bool = false         // 是否是地雷
    var isRevealed: Bool = false     // 是否已翻开
    var isFlagged: Bool = false      // 是否被标记旗帜
    var neighborMines: Int = 0       // 周围地雷数量 (0-8)

    /// 初始化一个空单元格
    init() {
        self.isMine = false
        self.isRevealed = false
        self.isFlagged = false
        self.neighborMines = 0
    }
}
