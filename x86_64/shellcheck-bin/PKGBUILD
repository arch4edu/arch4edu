# Maintainer: Silvio <s.i.l.v.io..f.r.i.c.k.e@gmail.com>
# Contribute via: https://github.com/silvio/archlinux-package--shellcheck-bin

# Contributor: katt <magunasu.b97@gmail.com>

pkgname=shellcheck-bin
pkgver=0.12.0
pkgrel=1
url='https://shellcheck.net'
pkgdesc='Shell script analysis tool (binary release, static)'
license=(GPL-3.0-only)
arch=(x86_64 armv6h aarch64)
conflicts=(
	"shellcheck"
	"shellcheck-git"
	"shellcheck-git-static"
)
provides=("shellcheck")

source_x86_64=(https://github.com/koalaman/"${pkgname%-bin}"/releases/download/v"$pkgver"/"${pkgname%-bin}"-v"${pkgver}".linux.x86_64.tar.xz)
source_armv6h=(https://github.com/koalaman/"${pkgname%-bin}"/releases/download/v"$pkgver"/"${pkgname%-bin}"-v"${pkgver}".linux.armv6hf.tar.xz)
source_aarch64=(https://github.com/koalaman/"${pkgname%-bin}"/releases/download/v"$pkgver"/"${pkgname%-bin}"-v"${pkgver}".linux.aarch64.tar.xz)

package() {
    install -Dm755 "${pkgname%-bin}-v${pkgver}/${pkgname%-bin}" -t "${pkgdir}/usr/bin"
}

sha512sums_x86_64=('2a6177d8b57b43292e8c281a2cff289c3fc2ec9f12ce36bba31679d13f53be380bcefa2f9e588fecc33a67fce0753718beae7434d374dd0a0c2744ec85ddc8fe')
sha512sums_armv6h=('035eba538319e9833765ba18c69318b096ed8e0c46fd250e3d0ddcd3ba7eed9a58deda7fdf3a79914a69d117976c7f52e23eb8f976d2ef2f368de097e46a69f8')
sha512sums_aarch64=('be78dc604171a969b651eaa21f53423155816d0ba25e31f03ec4ca67a444d2229cf9195073d7847ae5c15cbc31ef48f7967ea91b025b20f419da3832926e9589')
