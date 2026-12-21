# Maintainer: Fabio 'Lolix' Loli <fabio.loli@disroot.org> -> https://github.com/FabioLolix
# Contributor: txtsd <aur.archlinux@ihavea.quest>
# Contributor: Marcel Korpel <marcel[dot]korpel[at]gmail>
# Contributor: Olaf Bauer <hydro@freenet.de>

pkgname=makemkv
pkgver=2.1.0
pkgrel=3
pkgdesc="DVD and Blu-ray to MKV converter"
arch=(x86_64 i686 aarch64)
url="https://www.makemkv.com"
license=('LicenseRef-GuinpinSoft-inc-EULA' LGPL-2.1-or-later)
depends=(
    expat
    ffmpeg #libavcodec.so
    glibc
    hicolor-icon-theme
    libgcc
    libstdc++
    openssl
    qt5-base
    zlib
    )
optdepends=(
    'java-runtime: bdjava https://www.makemkv.com/bdjava/'
    'qt5-wayland: Wayland session'
    )
install=makemkv.install
_oss=2.1.1
source=(
    ${url}/download/makemkv-bin-${pkgver}.tar.gz
    ${url}/download/makemkv-oss-${_oss}.tar.gz
    ffmpeg9.patch
    makemkv.1
    makemkvcon.1
    )
sha256sums=('4f8b9d23bca6721193faf65be88acfa02513a7a683cb4deaf87cf17170c51b79'
            '96b9ff3a4695544ec420b3b92da188d2e5e12724d287f7a0e5d6fba6f0e2efe5'
            'd35ae9e841ac43297e17a08d8819b339c5058bbdfc150fab508a442365756929'
            '5573b2e4bade10d8cd258a7c235eb46f66ef8c8c97e5d5eb090c38fa0f94389b'
            'f12c0facf2f0071a9f728b138986f0a4c2b4ff6ace2dfb2e96364e215e9fda6f')

prepare() {
  cd "makemkv-oss-${_oss}"
  patch -Np1 < ../ffmpeg9.patch
}

build() {
  # https://forum.makemkv.com/forum/viewtopic.php?p=209554#p209554
  # https://github.com/flathub/com.makemkv.MakeMKV/issues/128
  #CFLAGS+=" -fno-strict-aliasing"
  #CXXFLAGS+=" -fno-strict-aliasing"

  cd "${srcdir}/makemkv-oss-${_oss}"
  ./configure --prefix=/usr
  make
}

package() {
  cd "${srcdir}/makemkv-oss-${_oss}"
  make DESTDIR="${pkgdir}" install

  cd "${srcdir}/makemkv-bin-${pkgver}"
  install -d tmp
  echo accepted > tmp/eula_accepted
  make DESTDIR="${pkgdir}" install

  install -Dm 644 src/eula_en_linux.txt "${pkgdir}/usr/share/licenses/${pkgname}/eula_en_linux.txt"

  cd "${srcdir}/"
  install -d "${pkgdir}/usr/share/man/man1/"
  install -m 644 -t "${pkgdir}/usr/share/man/man1/" makemkv.1 makemkvcon.1
}
