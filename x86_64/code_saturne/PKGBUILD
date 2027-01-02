# Maintainer: Vlad V. Voronenkov <vladvoronenkov at yandex dot ru>
# Contribuor: Jingbei Li
# Contributor: Heavysink <winstonwu91@gmail.com>
pkgname=code_saturne
pkgver=9.3.0
pkgrel=2
pkgdesc="An open source CFD software which solves the Navier-Stokes equations under different circumstances."
arch=(x86_64)
url="http://code-saturne.org"
license=('GPL')
depends=('libxml2' 'python-pyqt5' 'cgns' 'parmetis' 'scotch' 'med' 'hdf5')
makedepends=('doxygen' 'graphviz' 'gcc-fortran' 'libquadmath' 'python-setuptools' 'python-pip' 'autoconf' 'automake' 'libtool')
source=("$pkgname-$pkgver.tar.gz::https://github.com/code-saturne/code_saturne/archive/refs/tags/v$pkgver.tar.gz"
        "fix-format-security.patch")
sha512sums=('090f42728de9222094af6708b39b2098203cd9a05e273d02506ae29e354d1b2206afdb1d1d87b83971e3b3f3c7ed9b5d883ebf8ebe1be2d814bb7b7c209c1dd5'
            '95a03e548ba622f82d5ec3273935a182d6e5e5b058df7c1bcccaf288a6c4a14ac3759b29a0048235152f50804f1e7c6c5a06abfa29101db376482a55896810c8')

prepare() {
	cd "$pkgname-$pkgver"
	patch -Np1 -i ../fix-format-security.patch
}

build() {
	cd "$pkgname-$pkgver"
	./sbin/bootstrap
	./configure CC=cc CXX=g++ FC=gfortran --enable-shared --with-metis=/usr --with-scotch=/usr --prefix=/usr
	make
}

package() {
	cd "$pkgname-$pkgver"
	make DESTDIR="$pkgdir/" install
}
