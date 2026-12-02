# Maintainer: Adityarup Laha <me@adityaruplaha.me>

_pkgname=marquee
_pkgver=1.4.0
pkgname=r-${_pkgname,,}
pkgver=${_pkgver//-/.}
pkgrel=1
pkgdesc="Markdown Parser and Renderer for R Graphics"
arch=(x86_64)
url="https://cran.r-project.org/package=$_pkgname"
license=('MIT')
depends=(
  r-cli
  r-glue
  r-jpeg
  r-lifecycle
  r-png
  r-rlang
  r-s7
  r-systemfonts
  r-textshaping
  r-vctrs
)
makedepends=(
  r-cpp11
)
optdepends=(
  r-ggplot2
  r-gt
  r-gtable
  r-knitr
  r-patchwork
  r-ragg
  r-rmarkdown
  r-rsvg
  r-testthat
)
source=("https://cran.r-project.org/src/contrib/${_pkgname}_${_pkgver}.tar.gz")
md5sums=('3c87e45ca0e0bd44987bdfa9bc63b2d4')
b2sums=('191f60e8ca73244c4c2b8afabf3c6db25ff37189c84e98cd7d6b83f7f6a93f5b24dc9b64653ee17eb96d4ac3ba36629b29e5157e7266c26096c787c345cbfa98')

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
