# Maintainer: Guoyi Zhang <guoyizhang at malacology dot net>

_pkgname=gbm
_pkgver=2.3.2
pkgname=r-${_pkgname,,}
pkgver=${_pkgver//-/.}
pkgrel=1
pkgdesc="Generalized Boosted Regression Models"
arch=(x86_64)
url="https://cran.r-project.org/package=$_pkgname"
license=('GPL-2.0-or-later')
depends=(
  r
)
optdepends=(
  r-bookdown
  r-gridextra
  r-knitr
  r-pdp
  r-rmarkdown
  r-runit
  r-testthat
  r-viridis
)
source=("https://cran.r-project.org/src/contrib/${_pkgname}_${_pkgver}.tar.gz")
md5sums=('61ef10f61ea544ffd687315ec1e7c945')
b2sums=('13356504677c5647701d45ac6d09f9906f16c6f41f0fabdc1f0ea252dc39f740abd49c4cbd1941ef7e82d3d3c999437514cf7b95ce3e0cd8ed9609d96b33fc72')

build() {
  mkdir build
  R CMD INSTALL -l build "$_pkgname"
}

package() {
  install -d "$pkgdir/usr/lib/R/library"
  cp -a --no-preserve=ownership "build/$_pkgname" "$pkgdir/usr/lib/R/library"
}
