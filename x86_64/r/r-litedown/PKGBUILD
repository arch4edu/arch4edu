# Maintainer: Guoyi <kuoi@bioarchlinux.org>

_pkgname=litedown
_pkgver=1.1
pkgname=r-${_pkgname,,}
pkgver=${_pkgver//[:-]/.}
pkgrel=1
pkgdesc="A Lightweight Version of R Markdown"
arch=('x86_64')
url="https://cran.r-project.org/package=${_pkgname}"
license=('MIT')
depends=(
  r-xfun
)
optdepends=(
  r-rbibutils
  r-rstudioapi
  r-testit
  r-tinyimg
  r-tinytex
)
source=("https://cran.r-project.org/src/contrib/${_pkgname}_${_pkgver}.tar.gz")
md5sums=('da4a3119ebe1172658777e3b734ea1a7')
b2sums=('9207b9c41cae017dd7cc4a0165860e2322d598f63a20b7e5386cf9d14fcf756d7a2e1df968e0641707a7924af4563138175824e038ed87fc82579ce4bada74dc')

build() {
  mkdir build
  R CMD INSTALL -l build "$_pkgname"
}

package() {
  install -d "$pkgdir/usr/lib/R/library"
  cp -a --no-preserve=ownership "build/$_pkgname" "$pkgdir/usr/lib/R/library"
}
