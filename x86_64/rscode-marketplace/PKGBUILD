# Maintainer: Nguyen Ky <nhktmdzhg at google mail>

pkgname=rscode-marketplace
pkgver=1.151.0.1
pkgrel=1
pkgdesc='Enable Visual Studio Marketplace extension store in RSCode'
arch=('any')
url='https://marketplace.visualstudio.com/vscode'
license=('unknown')
depends=('python' 'rscode')
provides=("$pkgname")
install="$pkgname.install"
source=("$pkgname.hook" 'patch.py')
sha512sums=('346007d85f92affc348f2178b110b094d297303781aede5ce554a9a756aea84ec1e1cdce64f6653cfc5c1d4cd0091aa1e1a24fb58cc826f7d9f785db62eb68d6'
            '3f4ebfc2aa86cf3ce0505ae21a4b5278332889122cc56c1af6faec359e7f0a452a124105f24f77569b4bab2b90b8043d3a3b73477134b201746aeb2962d1842d')

package() {
    install -Dm644 "${srcdir}/${pkgname}.hook" "${pkgdir}/usr/share/libalpm/hooks/${pkgname}.hook"
    install -Dm755 "${srcdir}/patch.py" "${pkgdir}/usr/share/rscode-marketplace/patch.py"
}
