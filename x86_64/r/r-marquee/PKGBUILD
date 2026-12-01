# Maintainer: Adityarup Laha <me@adityaruplaha.me>

_pkgname=marquee
_pkgver=1.3.0
pkgname=r-${_pkgname,,}
pkgver=${_pkgver//-/.}
pkgrel=2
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
md5sums=('e399558ca833a7606a75d3ef048b28e3')
b2sums=('13ccc61e77cbb8a94ec9bb7c6605e57e771470c91d3559897bd21f1729c02f95737b98bb7775e32a165508f96cb0145b0e8488a32687bb5859229da44b1af660')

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
