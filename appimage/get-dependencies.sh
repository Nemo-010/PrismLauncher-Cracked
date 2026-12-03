#!/bin/sh

set -eu

echo "Installing package dependencies..."
echo "---------------------------------------------------------------"
pacman -Syu --noconfirm --needed \
	base-devel              \
	cmark                   \
	extra-cmake-modules     \
	git                     \
	jdk17-openjdk           \
	libarchive              \
	ninja                   \
	pkgconf                 \
	qrencode                \
	qt6-base                \
	qt6-networkauth         \
	qt6-svg                 \
	tomlplusplus            \
	xcb-util-cursor         \
	zlib

get-debloated-pkgs --add-common --prefer-nano

echo "Building Prism Launcher..."
echo "---------------------------------------------------------------"
git submodule update --init --depth 1 libraries/libnbtplusplus

if [ "${DEVEL_RELEASE-}" = 1 ]; then
	git rev-parse --short HEAD > "$HOME/version"
else
	TAG=$(git describe --tags --abbrev=0 2>/dev/null || git rev-parse --short HEAD)
	git checkout -q "$TAG"
	echo "$TAG" > "$HOME/version"
fi

JAVA_HOME=/usr/lib/jvm/java-17-openjdk \
	cmake -S . -B build -GNinja      \
	-DCMAKE_BUILD_TYPE=Release       \
	-DCMAKE_INSTALL_PREFIX=/usr      \
	-DBUILD_TESTING=OFF              \
	-DLauncher_BUILD_PLATFORM=anylinux
cmake --build build -j"$(nproc)"
cmake --install build

exit 0
