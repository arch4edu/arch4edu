# Maintainer: Pekka Ristola <pekkarr [at] protonmail [dot] com>
# Contributor: sukanka <su975853527@gmail.com>

_pkgname=restriktor
_pkgver=0.7
pkgname=r-${_pkgname,,}
pkgver=${_pkgver//-/.}
pkgrel=1
pkgdesc="Restricted Statistical Estimation and Inference for Linear Models"
arch=(any)
url="https://cran.r-project.org/package=$_pkgname"
license=('GPL-2.0-or-later')
depends=(
  r-lavaan
  r-mvtnorm
  r-nnls
  r-quadprog
)
optdepends=(
  r-bain
  r-future
  r-future.apply
  r-ggplot2
  r-knitr
  r-lme4
  r-metadat
  r-metafor
  r-parallelly
  r-progressr
  r-rmarkdown
  r-sandwich
  r-testthat
  r-tmvtnorm
)
source=("https://cran.r-project.org/src/contrib/${_pkgname}_${_pkgver}.tar.gz")
md5sums=('308dd38b2a026744b2c2544ee8148f04')
b2sums=('7241f9b0c3dc4dfac0576b18193cba3355982539023932f0865ce611f05430dba5d8199a0429b0fa55f3369340617df092bb6aefbaca6ccd4772a44eea22bd74')

build() {
  mkdir build
  R CMD INSTALL -l build "$_pkgname"
}

package() {
  install -d "$pkgdir/usr/lib/R/library"
  cp -a --no-preserve=ownership "build/$_pkgname" "$pkgdir/usr/lib/R/library"
}
