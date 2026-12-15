# Maintainer: sukanka <su975853527@gmail.com>

_pkgname=Gmedian
_pkgver=1.2.8
pkgname=r-${_pkgname,,}
pkgver=1.2.8
pkgrel=1
pkgdesc='Geometric Median, k-Medians Clustering and Robust Median PCA'
arch=('x86_64')
url="https://cran.r-project.org/package=${_pkgname}"
license=('GPL')
depends=(
  r
  r-rcpp
  r-rcpparmadillo
  r-robustbase
  r-rspectra
)
source=("https://cran.r-project.org/src/contrib/${_pkgname}_${_pkgver}.tar.gz")
sha256sums=('4c062e5f85380db53fd8c6d0762928a119ce2cbbf56b8342e6026184594b0714')

build() {
  R CMD INSTALL ${_pkgname}_${_pkgver}.tar.gz -l "${srcdir}"
}

package() {
  install -dm0755 "${pkgdir}/usr/lib/R/library"
  cp -a --no-preserve=ownership "${_pkgname}" "${pkgdir}/usr/lib/R/library"
}
# vim:set ts=2 sw=2 et:
