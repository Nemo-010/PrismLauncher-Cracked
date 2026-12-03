#!/bin/sh

set -eu

ARCH=$(uname -m)
VERSION=$(cat "$HOME/version")
export ARCH VERSION
export OUTPATH=./dist
export OUTNAME="Prism_Launcher-$VERSION-anylinux-$ARCH.AppImage"
export ADD_HOOKS="self-updater.hook"
export UPINFO="gh-releases-zsync|${GITHUB_REPOSITORY%/*}|${GITHUB_REPOSITORY#*/}|latest|*$ARCH.AppImage.zsync"
export ICON=/usr/share/icons/hicolor/256x256/apps/org.prismlauncher.PrismLauncher.png
export DESKTOP=/usr/share/applications/org.prismlauncher.PrismLauncher.desktop
export DEPLOY_OPENGL=1
export DEPLOY_VULKAN=1

quick-sharun /usr/bin/prismlauncher
quick-sharun --make-appimage
quick-sharun --test ./dist/*.AppImage

exit 0
