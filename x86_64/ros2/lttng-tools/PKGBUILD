# Maintainer: agony <27015 at riseup dot net>
# Contributor: Russ Webber <russ at rw dot id dot au>
# Contributor: Homalozoa <xuhaiwang at xiaomi dot com>
# Contributor: Philippe Proulx <pproulx@efficios.com>
# Contributor: Manuel Mendez <mmendez534 at gmail dot com>

pkgname=lttng-tools
pkgver=2.16.1
pkgrel=1
pkgdesc='LTTng tracing control tools'
arch=('x86_64')
url='https://lttng.org/'
license=('GPL-2.0-only' 'LGPL-2.1-only')
depends=('glibc' 'kmod' 'libgcc' 'libstdc++' 'libxml2' 'liburcu' 'lttng-ust>=2.16' 'popt')
makedepends=('asciidoc' 'xmlto')
optdepends=('babeltrace2: read traces with lttng view'
            'lttng-modules: kernel tracing'
            'man-db: man pages through lttng help')
provides=('lttng')
source=("https://lttng.org/files/${pkgname}/${pkgname}-${pkgver}.tar.bz2"
        "https://lttng.org/files/${pkgname}/${pkgname}-${pkgver}.tar.bz2.asc")
sha256sums=('5cb7e2c74303a5544202f5e487e8d80b747733cf979d7ef04a9aa7795fc92f52'
            'SKIP')
validpgpkeys=('7F49314A26E0DE78427680E05F1B2A0789F12B11')

build() {
  cd "${pkgname}-${pkgver}"
  ./configure --prefix=/usr --sysconfdir=/etc --with-kmod --enable-man-pages --disable-tests
  make
}

check() {
  cd "${pkgname}-${pkgver}"
  ./src/bin/lttng/lttng --version
}

package() {
  cd "${pkgname}-${pkgver}"
  make DESTDIR="${pkgdir}" install
}
