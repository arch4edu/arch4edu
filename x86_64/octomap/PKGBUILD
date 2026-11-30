# Maintainer: oysstu <oysstu a protonmail d com>
# Contributor: acxz <akashpatel2008 at yahoo dot com>
# Contributor: Andrew Sun <adsun701 at gmail dot com>
# Contributor: Benjamin Chrétien <chretien dot b+arch at gmail dot com>
# Contributor: Soo-Hyun Yoo <yoos117 at gmail dot com>

pkgname=octomap
pkgver=2.0.1
pkgrel=1
pkgdesc="Efficient probabilistic 3D mapping framework based on octrees"
arch=('i686' 'x86_64')
url="https://octomap.github.io/"
license=('BSD-3-Clause')
depends=()
makedepends=('cmake')
provides=('octomap')
conflicts=('octomap-git')
options=('staticlibs')
source=("${pkgname}-${pkgver}.tar.gz"::"https://github.com/OctoMap/octomap/archive/v${pkgver}.tar.gz")
sha256sums=('b3bbadf9ee9f05792d08f626dd0e784489fdad662eb2fbf311683241706bf60f')

_builddir="build-${pkgver}"

prepare() {
  cd "${pkgname}-${pkgver}"
}

build() {
  cmake -B ${_builddir} -S "${pkgname}-${pkgver}/octomap" \
    -DCMAKE_BUILD_TYPE='None' \
    -DCMAKE_INSTALL_PREFIX=/usr \
    -DCMAKE_INSTALL_LIBDIR=lib

  cmake --build ${_builddir}
}

package() {
    DESTDIR="${pkgdir}" cmake --install ${_builddir}
    install -Dm644 "${pkgname}-${pkgver}/octomap/LICENSE.txt" "${pkgdir}/usr/share/licenses/${pkgname}/LICENSE"
}
