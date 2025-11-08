#!/usr/bin/env ruby
# 自动添加 Models 文件到 Xcode 项目配置

require 'securerandom'
require 'fileutils'

PROJECT_FILE = 'Minesweeper.xcodeproj/project.pbxproj'

# 读取项目文件
content = File.read(PROJECT_FILE)

# 备份原文件
backup_file = "#{PROJECT_FILE}.backup"
FileUtils.cp(PROJECT_FILE, backup_file)
puts "✅ 已备份项目文件到: #{backup_file}"

# 生成 UUID
def generate_uuid
  SecureRandom.uuid.gsub('-', '').upcase[0...24]
end

# 要添加的文件
files = [
  { name: 'GameState.swift', path: 'Minesweeper Shared/Models/GameState.swift' },
  { name: 'Cell.swift', path: 'Minesweeper Shared/Models/Cell.swift' },
  { name: 'GameModel.swift', path: 'Minesweeper Shared/Models/GameModel.swift' }
]

# 为每个文件生成 UUID
files.each do |file|
  file[:file_ref_uuid] = generate_uuid
  file[:build_file_ios_uuid] = generate_uuid
  file[:build_file_macos_uuid] = generate_uuid
end

puts "\n📝 生成的 UUID:"
files.each do |file|
  puts "#{file[:name]}:"
  puts "  FileRef: #{file[:file_ref_uuid]}"
  puts "  iOS Build: #{file[:build_file_ios_uuid]}"
  puts "  macOS Build: #{file[:build_file_macos_uuid]}"
end

# 1. 添加 PBXFileReference
file_ref_section = content[/\/\* Begin PBXFileReference section \*\/.*?\/\* End PBXFileReference section \*\//m]
if file_ref_section
  new_refs = files.map do |file|
    "\t\t#{file[:file_ref_uuid]} /* #{file[:name]} */ = {isa = PBXFileReference; lastKnownFileType = sourcecode.swift; path = #{file[:name]}; sourceTree = \"<group>\"; };"
  end.join("\n")

  # 在 GameScene.swift 后面插入
  content.gsub!(/(\t\t\w+ \/\* GameScene\.swift \*\/ = \{[^\}]+\};)/, "\\1\n#{new_refs}")
  puts "\n✅ 已添加 PBXFileReference 条目"
end

# 2. 添加 PBXBuildFile (iOS)
build_file_section = content[/\/\* Begin PBXBuildFile section \*\/.*?\/\* End PBXBuildFile section \*\//m]
if build_file_section
  new_build_files = files.map do |file|
    [
      "\t\t#{file[:build_file_ios_uuid]} /* #{file[:name]} in Sources */ = {isa = PBXBuildFile; fileRef = #{file[:file_ref_uuid]} /* #{file[:name]} */; };",
      "\t\t#{file[:build_file_macos_uuid]} /* #{file[:name]} in Sources */ = {isa = PBXBuildFile; fileRef = #{file[:file_ref_uuid]} /* #{file[:name]} */; };"
    ]
  end.flatten.join("\n")

  content.gsub!(/(\t\t\w+ \/\* GameScene\.swift in Sources \*\/ = \{[^\}]+\};)/, "\\1\n#{new_build_files}")
  puts "✅ 已添加 PBXBuildFile 条目"
end

# 3. 找到 Minesweeper Shared 组，添加文件引用
shared_group_match = content.match(/(\w+) \/\* Minesweeper Shared \*\/ = \{[^}]*children = \([^)]+\);/m)
if shared_group_match
  group_uuid = shared_group_match[1]
  group_section = shared_group_match[0]

  # 在 children 数组中添加文件引用
  file_refs = files.map { |f| "\t\t\t\t#{f[:file_ref_uuid]} /* #{f[:name]} */," }.join("\n")

  # 找到 GameScene.swift 引用并在其后添加
  content.gsub!(/(#{group_uuid} \/\* Minesweeper Shared \*\/ = \{[^}]*children = \([^)]*\w+ \/\* GameScene\.swift \*\/,)/, "\\1\n#{file_refs}")
  puts "✅ 已添加文件到 Minesweeper Shared 组"
end

# 4. 添加到 iOS target 的 Sources Build Phase
ios_sources_match = content.match(/\/\* Sources \*\/ = \{[^}]*isa = PBXSourcesBuildPhase;[^}]*files = \([^)]+\w+ \/\* GameScene\.swift in Sources \*\/,[^)]+\);[^}]*\};/m)
if ios_sources_match
  ios_build_refs = files.map { |f| "\t\t\t\t#{f[:build_file_ios_uuid]} /* #{f[:name]} in Sources */," }.join("\n")

  content.gsub!(/(\/\* Sources \*\/ = \{[^}]*isa = PBXSourcesBuildPhase;[^}]*files = \([^)]*\w+ \/\* GameScene\.swift in Sources \*\/,)/, "\\1\n#{ios_build_refs}")
  puts "✅ 已添加文件到 iOS target 构建阶段"
end

# 5. 添加到 macOS target 的 Sources Build Phase
# (类似的逻辑，但需要找到 macOS 的 PBXSourcesBuildPhase)

# 写回文件
File.write(PROJECT_FILE, content)
puts "\n✅ 项目文件已更新！"
puts "\n现在可以运行以下命令验证:"
puts "  xcodebuild -scheme \"Minesweeper iOS\" -sdk iphonesimulator clean build"

puts "\n如果出现问题，可以恢复备份:"
puts "  cp #{backup_file} #{PROJECT_FILE}"
