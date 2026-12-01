# Maintainer: Pekka Ristola <pekkarr [at] protonmail [dot] com>
# Contributor: Guoyi Zhang <guoyizhang at malacology dot net>

_pkgname=RSQLite
_pkgver=3.54.1
pkgname=r-${_pkgname,,}
pkgver=${_pkgver//-/.}
pkgrel=1
pkgdesc="SQLite Interface for R"
arch=(x86_64)
url="https://cran.r-project.org/package=$_pkgname"
license=('LGPL-2.1-or-later')
depends=(
  r-bit64
  r-blob
  r-dbi
  r-memoise
  r-rlang
  sqlite
)
makedepends=(
  boost
  r-cpp11
)
_checkdepends=(
  r-dbitest
  r-testthat
)
optdepends=(
  r-callr
  r-cli
  r-dbitest
  r-decor
  r-gert
  r-gh
  r-hms
  r-httpuv
  r-knitr
  r-magrittr
  r-pkgconfig
  r-rmarkdown
  r-rvest
  r-testthat
  r-withr
  r-xml2
)
source=("https://cran.r-project.org/src/contrib/${_pkgname}_${_pkgver}.tar.gz")
md5sums=('f173842da4ab0f5fb9099a3fa60b41ce')
b2sums=('5aa6d91355e0b48128bacd62a7f35ea59ab983f9176343b6d3246ec50a15d139562ddee99fcc2a64074c9ce912e0464fc4c9d3276355825cafb9e35d46c65107')

prepare() {
  cd "$_pkgname/src"

  # Use the system SQLite library instead of the bundled copy
  rm vendor/sqlite3/sqlite3.c
  echo '#include <sqlite3.h>' > vendor/sqlite3/sqlite3.h
  echo '#include <sqlite3ext.h>' > vendor/extensions/sqlite3ext.h
  sed -i \
    -e '/^\$(SHLIB): vendor\/sqlite3\/sqlite3\.o$/d' \
    -e 's|^PKG_LIBS = vendor/sqlite3/sqlite3\.o|PKG_LIBS = -lsqlite3|' \
    Makevars
}

build() {
  mkdir build
  R CMD INSTALL -l build "$_pkgname"
}

_check() {
  cd "$_pkgname/tests"
  R_LIBS="$srcdir/build" NOT_CRAN=true Rscript --vanilla testthat.R
}

package() {
  install -d "$pkgdir/usr/lib/R/library"
  cp -a --no-preserve=ownership "build/$_pkgname" "$pkgdir/usr/lib/R/library"
}
