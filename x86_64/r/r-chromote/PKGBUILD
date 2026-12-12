# Maintainer: Jingbei Li <i@jingbei.li>
_cranname=chromote
_pkgver=0.6.0
pkgname=r-chromote
pkgver=${_pkgver//-/.}
pkgrel=1
pkgdesc="Headless Chrome Web Browser Interface"
arch=(x86_64)
url="https://cran.r-project.org/package=${_cranname}"
license=(MIT + file LICENSE)
depends=(r r-cli r-curl r-fastmap r-jsonlite r-later r-magrittr r-processx r-promises r-r6 r-rlang r-websocket r-withr r-zip)
makedepends=(gcc-fortran)
optdepends=(r-knitr r-rmarkdown r-showimage r-testthat)
source=("https://cran.r-project.org/src/contrib/${_cranname}_${_pkgver}.tar.gz")

build() {
  R CMD INSTALL ${_cranname}_${_pkgver}.tar.gz -l "${srcdir}"
}

package() {
  install -dm0755 "${pkgdir}/usr/lib/R/library"
  cp -a --no-preserve=ownership "${_cranname}" "${pkgdir}/usr/lib/R/library"
  install -Dm644 "${_cranname}/LICENSE" "${pkgdir}/usr/share/licenses/${pkgname}/LICENSE"
}
sha256sums=('f6c0b0772021cdf0dba598390cf5514a362e277db67fea74b8840538e953c60d')
