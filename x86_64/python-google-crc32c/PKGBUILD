# Maintainer: a821
# Contributor Luis Martinez <luis dot martinez at disroot dot org>
# Contributor: Kaizhao Zhang <zhangkaizhao@gmail.com>

_name=google_crc32c
pkgname=python-google-crc32c
pkgver=1.9.1
pkgrel=1
pkgdesc="Wraps Google's crc32c library into a Python wrapper"
arch=('x86_64')
url="https://github.com/googleapis/google-cloud-python/tree/main/packages/google-crc32c"
license=('Apache-2.0')
depends=('glibc' 'python' 'google-crc32c')
makedepends=('python-build' 'python-installer' 'python-setuptools' 'python-wheel')
checkdepends=('python-pytest')
source=("https://files.pythonhosted.org/packages/source/${_name::1}/${_name}/${_name}-${pkgver}.tar.gz"
         fix-pyproject-toml.patch)
sha256sums=('e47d676744bbfbabe31c9d05f3edb826456b0f38a2522709c10f75975c628c08'
            '0c1d3fa7e9d737af8f80095a0c58214cbb8bdf0083eb749aaf50a0ba7d9de53c')

prepare() {
	## remove lib64 from runpath
	cd "$_name-$pkgver"
	sed -i '78,79d' setup.py
	patch -p1 < ../fix-pyproject-toml.patch
}

build() {
	cd "$_name-$pkgver"
	CRC32C_INSTALL_PREFIX=/usr python -m build --wheel --no-isolation
}

check() {
	cd "$_name-$pkgver"
	local _ver="$(python -c 'import sys; print("".join(map(str, sys.version_info[:2])))')"
	PYTHONPATH="$PWD/build/lib.linux-$CARCH-cpython-$_ver" pytest -x tests
}

package() {
	cd "$_name-$pkgver"
	python -m installer --destdir="$pkgdir/" dist/*.whl
	install -Dm644 -t "$pkgdir/usr/share/doc/$pkgname/" README.md
}
