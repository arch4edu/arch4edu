# Maintainer:
# Contributor: Javier Tiá <javier dot tia at gmail dot com>

# options
: ${_ver_clang=22}
: ${_ver_jdk:=25}

: ${_install_path:=usr/lib}

_llvm_ver_maj=$(LC_ALL=C pacman -Si "llvm${_ver_clang:-}" | grep -Pom1 '^Version\s+:\s+\K[0-9]+')

_pkgname="sourcetrail"
pkgname="$_pkgname"
pkgver=2026.12
pkgrel=2
pkgdesc='Interactive source explorer for C/C++ and Java'
url="https://github.com/petermost/Sourcetrail"
license=('GPL-3.0-only')
arch=('x86_64')

depends=(
  "clang${_ver_clang:-}<$((_llvm_ver_maj + 1))"
  "llvm${_ver_clang:-}-libs<$((_llvm_ver_maj + 1))"
  'hicolor-icon-theme'
  'libboost_filesystem.so'      # boost-libs
  'libboost_locale.so'          # boost-libs
  'libboost_program_options.so' # boost-libs
  'libsqlite3.so'
  'qt6-base'
  'qt6-svg'
  'tinyxml'
)
makedepends=(
  "jdk${_ver_jdk:?}-openjdk"
  "lld${_ver_clang:-}"
  "llvm${_ver_clang:-}"

  'boost'
  'cmake'
  'git'
  'maven'
  'ninja'

  'imagemagick'
  'patchelf'
)
optdepends=(
  "jre${_ver_jdk}-openjdk"
)

_pkgsrc="petermost.sourcetrail"
source=("$_pkgsrc"::"git+$url.git#tag=$pkgver")
sha256sums=('effb423223e6699cba2da9fc79f979d559abbdd9767bcb18dffc6dc2acc9f72c')

prepare() {
  cd "$_pkgsrc"

  # resize icon
  magick "src/resources/icon/logo_1024_1024.png" -resize 512x512 "../$_pkgname.png"

  # prevent failure from checkVersionRange
  sed -e 's/FATAL_ERROR/WARNING/' -i cmake/Sourcetrail.cmake

  # let build system control compiler options
  sed -e '/INTERPROCEDURAL/d' -e '/add_compile_options/d' -i CMakeLists.txt

  # allow any boost version
  sed -E -e '/set\(BOOST_MAX_VERSION/s&^.*$&set(BOOST_MAX_VERSION 99.99)&' -i CMakeLists.txt

  # fix missing language for try_compile
  sed -E -e 's&(LANGUAGES) (CXX)$&\1 C \2&' -i CMakeLists.txt

  # fix linker failure from undefined symbol
  sed -e '8a #include <clang/AST/NestedNameSpecifier.h>' -i src/lib_cxx/data/parser/cxx/name_resolver/CxxSpecifierNameResolver.cpp

  # missing header for std::shared_ptr
  sed -e '4a #include <memory>' -i src/lib/utility/interprocess/SharedMemory.h
}

build() (
  export CC=clang
  export CXX=clang++
  export LDFLAGS+=" -fuse-ld=lld"

  export PATH="/usr/lib/llvm${_ver_clang:-}/bin:$PATH"
  export LD_LIBRARY_PATH="/usr/lib/llvm${_ver_clang:-}/lib"

  export Clang_DIR="/usr/lib/llvm${_ver_clang:-}/cmake/clang"
  export LLVM_DIR="/usr/lib/llvm${_ver_clang:-}/cmake/llvm"

  local _jdk_home="$(archlinux-java status | grep -Eom1 "\\S*${_ver_jdk}\\S*")"
  export JAVA_HOME="/usr/lib/jvm/${_jdk_home:?}"

  local _cmake_options=(
    -B build
    -S "$_pkgsrc"
    -G Ninja
    -DCMAKE_BUILD_TYPE=None
    -Wno-author

    -DBUILD_CXX_LANGUAGE_PACKAGE=ON
    -DBUILD_JAVA_LANGUAGE_PACKAGE=ON
    -DBUILD_PYTHON_LANGUAGE_PACKAGE=OFF # prebuilt modules don't work on Arch
    -DBUILD_UNIT_TESTS_PACKAGE=OFF
    -DCMAKE_EXPORT_COMPILE_COMMANDS=ON
    -DCMAKE_VERBOSE_MAKEFILE=OFF
  )

  cmake "${_cmake_options[@]}"
  cmake --build build
)

package() {
  # binaries
  install -Dm755 "build/app/Sourcetrail" "$pkgdir/$_install_path/$_pkgname/$_pkgname"
  patchelf --add-rpath '$ORIGIN' "$pkgdir/$_install_path/$_pkgname/$_pkgname"

  install -Dm755 "build/app/sourcetrail_indexer" -t "$pkgdir/$_install_path/$_pkgname/"
  patchelf --add-rpath '$ORIGIN' "$pkgdir/$_install_path/$_pkgname"/sourcetrail_indexer

  # data
  local _path="$pkgdir/$_install_path/$_pkgname"
  mkdir -pm755 "$_path"
  cp -a "$_pkgsrc/bin/app"/{data,user} "$_path/"
  cp -a "build/app/data"/{cxx,java} "$_path/data/"

  # icon
  install -Dm644 "$_pkgname.png" "$pkgdir/usr/share/icons/hicolor/512x512/$_pkgname.png"

  # launcher
  install -Dm644 /dev/stdin "$pkgdir/usr/share/applications/$_pkgname.desktop" << END
[Desktop Entry]
Type=Application
Name=${_pkgname^}
Comment=$pkgdesc
Exec=$_pkgname
Icon=$_pkgname
Terminal=false
StartupNotify=true
StartupWMClass=Sourcetrail
MimeType=application/x-sourcetrail;
Categories=Development;
END

  # script
  install -Dm755 /dev/stdin "$pkgdir/usr/bin/$_pkgname" << END
#!/usr/bin/env bash
SOURCETRAIL_PATH=/$_install_path/$_pkgname

export QT_XKB_CONFIG_ROOT="/usr/share/X11/xkb:\$QT_XKB_CONFIG_ROOT"
export QT_QPA_FONTDIR="\$SOURCETRAIL_PATH/data/fonts:\$QT_QPA_FONTDIR"
export SOURCETRAIL_VIA_SCRIPT=1
export OPENSSL_CONF=/etc/ssl/

_jdk_home="\$(archlinux-java status | grep -Eom1 "\\S*${_ver_jdk}\\S*")"
if [ -n "\$_jdk_home" ]; then
  export JAVA_HOME="/usr/lib/jvm/\$_jdk_home"
fi

exec \$SOURCETRAIL_PATH/$_pkgname "\$@"
END

  # permissions
  chmod -R u+rwX,go+rX,go-w "$pkgdir/"
}
