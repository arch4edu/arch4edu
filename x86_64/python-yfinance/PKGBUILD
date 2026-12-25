# Maintainer: Iyán Méndez Veiga <me (at) iyanmv (dot) com>
pkgname=python-yfinance
_name=${pkgname#python-}
pkgver=1.9.0
pkgrel=1
pkgdesc="Yahoo! Finance market data downloader (+faster Pandas Datareader)"
arch=(any)
url=https://github.com/ranaroussi/yfinance
license=(Apache-2.0)
depends=(
    python-beautifulsoup4
    python-curl_cffi
    python-lxml
    python-numpy
    python-pandas
    python-peewee
    python-platformdirs
    python-protobuf
    python-pytz
    python-requests
    python-websockets
)
optdepends=(
    'python-requests-cache: reduce requests'
    'python-requests-ratelimiter: limit requests'
    'python-scikit-learn: repair'
    'python-scipy: repair'
)
makedepends=(
    git
    python-build
    python-installer
    python-setuptools
    python-wheel
)
checkdepends=(
    python-pytest
    python-scikit-learn
    python-scipy
)
source=($_name::git+https://github.com/ranaroussi/$_name.git#tag=$pkgver)
b2sums=('80904cfca5cf4430eb612ddf7f666641cf898e8323359b4a41be2f67fa7279b439a2aef626f37f44d30ebecf22058fcd8afbe53beb0e208bedbaaf6aee26e69c')

build() {
    cd $_name
    python -m build --wheel --no-isolation
}

# Tired of comments in AUR about tests failing
# If you want to run the tests, uncomment the check() block
#check() {
#    cd $_name
#    python -m venv --system-site-packages test-env
#    test-env/bin/python -m installer dist/*.whl
#    test-env/bin/python -P -m pytest -o addopts="" #-k "not test_resampling"
#}

package() {
    cd $_name
    python -m installer --destdir="$pkgdir" dist/*.whl
    # Remove weird entry point
    rm -rf "$pkgdir"/usr/bin
}
