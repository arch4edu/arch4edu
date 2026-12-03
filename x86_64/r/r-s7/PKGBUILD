# Maintainer: peippo <christoph+aur@christophfink.com>

_cranname=S7
_cranver=1.0.0
pkgname=r-${_cranname,,}
pkgdesc="An Object Oriented System Meant to Become a Successor to S3 and S4"
url="https://cran.r-project.org/package=${_cranname}"
license=("MIT")
pkgver=${_cranver//[:-]/.}
pkgrel=1

arch=("i686" "x86_64")
depends=(
    "r"
)
optdepends=(
    "r-bench"
    "r-covr"
    "r-knitr"
    "r-rmarkdown"
    "r-tibble"
)

checkdepends=(
    "${optdepends[@]}"
    "r-testthat"
)

source=("https://cran.r-project.org/src/contrib/${_cranname}_${_cranver}.tar.gz")
b2sums=('fd4cc4a91cc528ca12e9da053138c2fe925a82c535e79f4aaa761e574f867aaca4e53533eaf9f5c869473f9cac9a69a1e9c52a15e2cf8b2f3f1077fba071bf0e')

build() {
    mkdir -p "${srcdir}/build/"
    R CMD INSTALL ${_cranname}_${_cranver}.tar.gz -l "${srcdir}/build/"
}

check() {
    export R_LIBS="build/"
    R CMD check --no-manual "${_cranname}"
}

package() {
    install -dm0755 "${pkgdir}/usr/lib/R/library"
    cp -a --no-preserve=ownership "${srcdir}/build/${_cranname}" "${pkgdir}/usr/lib/R/library"
    if [[ -f "${_cranname}/LICENSE" ]]; then
        install -Dm0644 "${_cranname}/LICENSE" "${pkgdir}/usr/share/licenses/${pkgname}/LICENSE"
    fi
}
