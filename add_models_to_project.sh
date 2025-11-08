#!/bin/bash

# 自动将 Models 文件添加到 Xcode 项目的脚本
# 使用方法: chmod +x add_models_to_project.sh && ./add_models_to_project.sh

echo "=== 扫雷游戏 - 添加 Model 文件到 Xcode 项目 ==="
echo ""
echo "此脚本将帮助你在 Xcode 中添加以下文件："
echo "  - Minesweeper Shared/Models/GameState.swift"
echo "  - Minesweeper Shared/Models/Cell.swift"
echo "  - Minesweeper Shared/Models/GameModel.swift"
echo ""
echo "请按照以下步骤操作:"
echo ""
echo "1. 打开 Xcode 项目:"
echo "   open Minesweeper.xcodeproj"
echo ""
echo "2. 在 Xcode 左侧导航栏中，找到 'Minesweeper Shared' 文件夹"
echo ""
echo "3. 右键点击 'Minesweeper Shared' 文件夹，选择 'Add Files to \"Minesweeper\"...'"
echo ""
echo "4. 在弹出的文件选择对话框中:"
echo "   - 导航到: Minesweeper Shared/Models/"
echo "   - 选中全部 3 个 .swift 文件 (GameState.swift, Cell.swift, GameModel.swift)"
echo "   - 取消勾选 'Copy items if needed' (文件已在正确位置)"
echo "   - 确保勾选 'Add to targets:'下的两个选项:"
echo "     ☑️ Minesweeper iOS"
echo "     ☑️ Minesweeper macOS"
echo "   - 点击 'Add' 按钮"
echo ""
echo "5. 验证文件已添加:"
echo "   - 在 Xcode 中按 Cmd+B 构建项目"
echo "   - 应该可以成功编译"
echo ""
echo "6. 或者，你可以运行以下命令验证编译:"
echo "   xcodebuild -scheme \"Minesweeper iOS\" -sdk iphonesimulator clean build"
echo ""

# 自动打开 Xcode 项目
echo "正在打开 Xcode 项目..."
open Minesweeper.xcodeproj

echo ""
echo "Xcode 已打开，请按照上述步骤手动添加文件。"
echo ""
