# Maintainer: Neptunium93 < tymothe_billerey at fastmail dot fr >
# Contributor: Michal Wojdyla < micwoj9292 at gmail dot com >
# Contributor: Mubashshir <ahmubashshir@gmail.com>
# from: pypi
# what: PyGLM

pkgname='python-pyglm'
pkgver='2.8.5'
pkgrel=1
pkgdesc="OpenGL Mathematics library for Python"
url="https://github.com/Zuzu-Typ/PyGLM"
depends=('glm' 'python')
makedepends=(
	'git'
	'python-build'
	'python-installer'
	'python-setuptools'
	'python-wheel'
)
license=('Zlib')
arch=('x86_64')
source=("$pkgname::git+https://github.com/Zuzu-Typ/PyGLM.git#tag=$pkgver")
sha256sums=('34c557f7f910e5c4c3e61bd478ca9cc7b4ba8460067ffb1f8202f5439e921b57')

build() {
	cd "$srcdir/$pkgname"
	CFLAGS="$CFLAGS -Wno-all" python -m build --wheel --no-isolation
}

package() {
	cd "$srcdir/$pkgname"
	python -m installer --destdir="$pkgdir" --compile-bytecode=1 dist/*.whl
}
