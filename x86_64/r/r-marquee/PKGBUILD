# Maintainer: Adityarup Laha <me@adityaruplaha.me>

_pkgname=marquee
_pkgver=1.4.1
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
md5sums=('cf3cacee2cd84beb502e437cef621d8b')
b2sums=('d1f2183b821552d29817ab8ff00018cd312b683f91589f49ea24b9e2d2a97e6b9e515deaab49fc362be63a269f4bf7aa0dd07b8d4bb0c88fe74c4b421e16b624')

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
