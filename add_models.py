#!/usr/bin/env python3
"""
自动将 Models 文件添加到 Xcode 项目
适用于 Xcode 26.1
"""

import uuid
import re
import shutil

PROJECT_FILE = 'Minesweeper.xcodeproj/project.pbxproj'

def generate_xcode_uuid():
    """生成 Xcode 风格的 24 位 UUID"""
    return uuid.uuid4().hex[:24].upper()

def backup_project():
    """备份项目文件"""
    backup = PROJECT_FILE + '.backup'
    shutil.copy(PROJECT_FILE, backup)
    print(f"✅ 已备份到: {backup}")
    return backup

def read_project():
    """读取项目文件"""
    with open(PROJECT_FILE, 'r', encoding='utf-8') as f:
        return f.read()

def write_project(content):
    """写入项目文件"""
    with open(PROJECT_FILE, 'w', encoding='utf-8') as f:
        f.write(content)

def main():
    print("=== 添加 Models 文件到 Xcode 项目 ===\n")

    # 备份
    backup_file = backup_project()

    # 读取项目文件
    content = read_project()

    # 定义要添加的文件
    files = [
        {'name': 'GameState.swift', 'path': 'GameState.swift'},
        {'name': 'Cell.swift', 'path': 'Cell.swift'},
        {'name': 'GameModel.swift', 'path': 'GameModel.swift'},
    ]

    # 为每个文件生成 UUID
    for f in files:
        f['file_ref'] = generate_xcode_uuid()
        f['build_ios'] = generate_xcode_uuid()
        f['build_macos'] = generate_xcode_uuid()

    print("\n📝 生成的 UUID:")
    for f in files:
        print(f"  {f['name']}: {f['file_ref']}")

    # 1. 添加 PBXFileReference
    print("\n[1/4] 添加 PBXFileReference...")
    file_refs = '\n'.join([
        f"\t\t{f['file_ref']} /* {f['name']} */ = {{isa = PBXFileReference; lastKnownFileType = sourcecode.swift; path = {f['path']}; sourceTree = \"<group>\"; }};"
        for f in files
    ])

    # 找到 GameScene.swift 的 FileReference 并在后面插入
    pattern = r'(\t\t\w+ /\* GameScene\.swift \*/ = \{[^}]+\};)'
    content = re.sub(pattern, rf'\1\n{file_refs}', content)

    # 2. 添加 PBXBuildFile
    print("[2/4] 添加 PBXBuildFile...")
    build_files = '\n'.join([
        f"\t\t{f['build_ios']} /* {f['name']} in Sources */ = {{isa = PBXBuildFile; fileRef = {f['file_ref']} /* {f['name']} */; }};\n"
        f"\t\t{f['build_macos']} /* {f['name']} in Sources */ = {{isa = PBXBuildFile; fileRef = {f['file_ref']} /* {f['name']} */; }};"
        for f in files
    ])

    pattern = r'(\t\t\w+ /\* GameScene\.swift in Sources \*/ = \{[^}]+\};)'
    content = re.sub(pattern, rf'\1\n{build_files}', content)

    # 3. 添加到 Minesweeper Shared 组
    print("[3/4] 添加到 Minesweeper Shared 组...")

    # 找到 Minesweeper Shared 组的 children 部分
    # 在 GameScene.swift 后面添加新文件
    pattern = r'(\/\* Minesweeper Shared \*/ = \{[^}]*children = \([^)]*\w+ /\* GameScene\.swift \*/,)'

    children_refs = '\n'.join([
        f"\t\t\t\t{f['file_ref']} /* {f['name']} */,"
        for f in files
    ])

    content = re.sub(pattern, rf'\1\n{children_refs}', content)

    # 4. 添加到构建阶段
    print("[4/4] 添加到构建阶段...")

    # 找到所有的 PBXSourcesBuildPhase 并添加文件
    # iOS target
    ios_refs = '\n'.join([
        f"\t\t\t\t{f['build_ios']} /* {f['name']} in Sources */,"
        for f in files
    ])

    # 找到包含 GameScene.swift in Sources 的 PBXSourcesBuildPhase
    pattern = r'(/\* Sources \*/ = \{[^}]*isa = PBXSourcesBuildPhase;[^}]*files = \([^)]*\w+ /\* GameScene\.swift in Sources \*/,)'
    matches = list(re.finditer(pattern, content))

    if len(matches) >= 2:
        # 第一个是 iOS，第二个是 macOS
        ios_match = matches[0]
        macos_match = matches[1]

        # 先处理 macOS (后面的)，避免位置偏移
        macos_refs = '\n'.join([
            f"\t\t\t\t{f['build_macos']} /* {f['name']} in Sources */,"
            for f in files
        ])

        # 在 macOS 的 GameScene.swift 后插入
        content = content[:macos_match.end()] + '\n' + macos_refs + content[macos_match.end():]

        # 在 iOS 的 GameScene.swift 后插入
        content = content[:ios_match.end()] + '\n' + ios_refs + content[ios_match.end():]

    # 写入文件
    write_project(content)

    print("\n✅ 项目文件已更新！")
    print("\n现在可以在 Xcode 中构建项目，或运行:")
    print("  xcodebuild -scheme \"Minesweeper iOS\" -sdk iphonesimulator clean build")
    print(f"\n如果出现问题，可以恢复备份:")
    print(f"  cp {backup_file} {PROJECT_FILE}")

if __name__ == '__main__':
    main()
