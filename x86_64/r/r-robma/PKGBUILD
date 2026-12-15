# system requirements: JAGS >= 4.3.0 (https://mcmc-jags.sourceforge.io/)
# Maintainer: sukanka <su975853527@gmail.com>

_pkgname=RoBMA
_pkgver=5.0.0
pkgname=r-${_pkgname,,}
pkgver=5.0.0
pkgrel=1
pkgdesc='Robust Bayesian Meta-Analyses'
arch=('x86_64')
url="https://cran.r-project.org/package=${_pkgname}"
license=('GPL')
depends=(
  jags
  r
  r-bayestools
  r-bridgesampling
  r-coda
  r-ggplot2
  r-loo
  r-mvtnorm
  r-ps
  r-rdpack
  r-rjags
  r-rlang
  r-runjags
  r-scales
  r-statmod
)
optdepends=(
  r-cli
  r-covr
  r-emmeans
  r-fixest
  r-knitr
  r-lme4
  r-metabma
  r-metadat
  r-metafor
  r-parallel
  r-pkgload
  r-posterior
  r-processx
  r-r6
  r-rmarkdown
  r-testthat
  r-vdiffr
  r-weightr
  r-withr
)
source=("https://cran.r-project.org/src/contrib/${_pkgname}_${_pkgver}.tar.gz")
sha256sums=('c5deed2201283064fb66c71d14fcee4cc8638a2a9a96b3757b3d3e663a1c480f')

build() {
  R CMD INSTALL ${_pkgname}_${_pkgver}.tar.gz -l "${srcdir}"
}

package() {
  install -dm0755 "${pkgdir}/usr/lib/R/library"
  cp -a --no-preserve=ownership "${_pkgname}" "${pkgdir}/usr/lib/R/library"
}
# vim:set ts=2 sw=2 et:
