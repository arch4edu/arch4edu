# Maintainer: Iyán Méndez Veiga <me (at) iyanmv (dot) com>
_pkgname=qiskit-mitigation
pkgname=python-${_pkgname}
pkgver=0.3.0
pkgrel=1
pkgdesc="A toolbox for handling noise in quantum computations"
arch=(any)
url=https://github.com/Qiskit/qiskit-mitigation
license=(Apache-2.0)
depends=(
    python-numpy
    python-qiskit
    python-matplotlib
    python-pauli-prop
    python-plotly
    python-rustworkx
    python-samplomatic
    python-scipy
)
makedepends=(
    git
    python-build
    python-installer
    python-maturin
)
checkdepends=(
    python-ddt
    python-qiskit-ibm-runtime
    python-pytest
)
source=($_pkgname::git+$url.git#tag=$pkgver)
b2sums=('c0bc1e729baf73bfbfa6d63b292d4664f2c5ee6829973a9f8605eab76de9f0d318ca9613e05bd12cbd878777dee34fb9a99870454af40b6f5e18723dc3dbbe41')

build() {
    cd $_pkgname
    python -m build --wheel --no-isolation
}

check() {
    cd $_pkgname
    python -m venv --system-site-packages test-env
    test-env/bin/python -m installer dist/*.whl
    rm -rf ${_pkgname//-/_}
    test-env/bin/python -P -m pytest -o addopts=""
}

package() {
    cd $_pkgname
    python -m installer --destdir="$pkgdir" dist/*.whl
    install -Dm644 LICENSE.txt "$pkgdir"/usr/share/licenses/$pkgname/LICENSE
}
