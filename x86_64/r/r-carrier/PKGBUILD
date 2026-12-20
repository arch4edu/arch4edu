# Maintainer: Adityarup Laha <me@adityaruplaha.me>

_pkgname=carrier
_pkgver=0.4.0
pkgname=r-${_pkgname,,}
pkgver=${_pkgver//-/.}
pkgrel=1
pkgdesc="Isolate Functions for Remote Execution"
arch=(any)
url="https://cran.r-project.org/package=$_pkgname"
license=('MIT')
depends=(
  r-lobstr
  r-rlang
)
optdepends=(
  r-testthat
)
source=("https://cran.r-project.org/src/contrib/${_pkgname}_${_pkgver}.tar.gz")
md5sums=('38bb86eb07cdddf511ace86ce2cffa0e')
b2sums=('8ecbca61149b9a0bd72352168c7226f770145f30fa77ae636ad3a3b041cf28c4d3947c51e1b811e1c4d86b5792278798875171957b98e1b0f64675831d6a54f6')

build() {
  mkdir build
  R CMD INSTALL -l build "$_pkgname"
}

package() {
  install -d "$pkgdir/usr/lib/R/library"
  cp -a --no-preserve=ownership "build/$_pkgname" "$pkgdir/usr/lib/R/library"

  install -d "$pkgdir/usr/share/licenses/$pkgname"
  ln -s "/usr/lib/R/library/$_pkgname/LICENSE" "$pkgdir/usr/share/licenses/$pkgname"
}
