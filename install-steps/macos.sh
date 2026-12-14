# =========================================================
# 访客账户（⚠️ 依赖系统脚本路径，macOS 27 可能已重构）
# =========================================================
# 禁用访客账户
sudo bash install-steps/guest_account.sh disable

# =========================================================
# 键盘行为
# =========================================================
# ✅ F1-F12 作为标准功能键（不自动变亮度/音量）
defaults write -globalDomain com.apple.keyboard.fnState -int 1

# ✅ 开启完全键盘控制（Tab 可聚焦所有控件）
defaults write NSGlobalDomain AppleKeyboardUIMode -int 3

# ✅ Dock 放左边
defaults write com.apple.dock orientation -string left

# （可选）显示电池百分比 —— 新系统在 控制中心/菜单栏 设置里更稳
# defaults write com.apple.menuextra.battery ShowPercent -string "YES"

# =========================================================
# 菜单栏 / 窗口外观
# =========================================================
# ⚠️ 关闭菜单栏透明：AppleEnableMenuBarTransparency 在 Liquid Glass 时代已基本无效
#    新版走 系统设置 → 外观 → 减少透明效果
# defaults write NSGlobalDomain AppleEnableMenuBarTransparency -bool false

# ✅ 加快窗口缩放动画
defaults write NSGlobalDomain NSWindowResizeTime -float 0.001

# =========================================================
# Finder
# =========================================================
# ✅ 始终显示文件扩展名
defaults write NSGlobalDomain AppleShowAllExtensions -bool true

# ⚠️ 禁用磁盘映像校验：skip-verify 系列键在新版 diskimages 框架可能被忽略
#    实际影响很小，保留也无副作用
defaults write com.apple.frameworks.diskimages skip-verify -bool true
defaults write com.apple.frameworks.diskimages skip-verify-locked -bool true
defaults write com.apple.frameworks.diskimages skip-verify-remote -bool true

# （注释掉的 Finder 细项，按需开启）
# defaults write com.apple.finder CreateDesktop true
# defaults write com.apple.finder QLEnableTextSelection -boolean true
# defaults write com.apple.finder ShowExternalHardDrivesOnDesktop -boolean false
# defaults write com.apple.finder ShowRemovableMediaOnDesktop -boolean false
# defaults write com.apple.finder FXEnableExtensionChangeWarning -boolean false

# =========================================================
# 触摸板
# =========================================================
# ⚠️ 三指拖动：TrackpadThreeFingerDrag 在较新系统已迁移到辅助功能设置
#    新版正确路径：系统设置 → 辅助功能 → 指针控制 → 三指拖移
#    下面两条写了不报错，但大概率不生效
defaults write com.apple.driver.AppleBluetoothMultitouch.trackpad TrackpadThreeFingerDrag -bool true
defaults write com.apple.AppleMultitouchTrackpad TrackpadThreeFingerDrag -bool true

# =========================================================
# 用户目录 / 菜单栏图标
# =========================================================
# ✅ 显示 ~/Library
chflags nohidden ~/Library

# =========================================================
# 输入体验（打字相关）
# =========================================================
# ✅ 禁用智能引号
defaults write NSGlobalDomain NSAutomaticQuoteSubstitutionEnabled -bool false
# ✅ 禁用智能破折号
defaults write NSGlobalDomain NSAutomaticDashSubstitutionEnabled -bool false
# ✅ 禁用自动拼写纠正
defaults write NSGlobalDomain NSAutomaticSpellingCorrectionEnabled -bool false

# =========================================================
# 安全策略（⚠️ 需谨慎）
# =========================================================
# ⚠️ 关闭 Gatekeeper 全局校验：spctl --master-disable 在新版仍可用但会被
#    “允许任何来源”在图形界面里悄悄重置；且 macOS 27 安全策略更严
sudo spctl --master-disable

# ⚠️ 关闭下载隔离属性（LSQuarantine）：键仍在，但部分系统进程会重新写入
defaults write com.apple.LaunchServices LSQuarantine -bool false

# =========================================================
# 模拟器
# =========================================================
# ✅ 允许 iPhone 模拟器全屏
defaults write com.apple.iphonesimulator AllowFullscreenMode -bool YES

# =========================================================
# 截图（⚠️ 重点）
# =========================================================
# ⚠️ 关闭窗口截图阴影：disable-shadow 在 Tahoe 起就“时灵时不灵”，
#    重启/系统更新后可能复位。最稳还是截图时按住 Option 点窗口
defaults write com.apple.screencapture disable-shadow -bool true

# =========================================================
# 让配置生效
# =========================================================
echo "Restart Finder Dock Mail SystemUIServer"
for app in Finder Dock Mail SystemUIServer; do
  killall "$app" >/dev/null 2>&1
done
# 截图相关再踢一下 UI 服务
killall SystemUIServer 2>/dev/null