# Maintainer: Astro Benzene <universebenzene at sina dot com>
pkgname=python-pytest-astropy
_pyname=pytest_astropy
pkgver=0.12.0
pkgrel=1
pkgdesc="Metapackage for all the testing machinery used by the Astropy Project"
arch=('any')
url="https://github.com/astropy/pytest-astropy"
license=('BSD-3-Clause')
depends=('python'
         'python-pytest>=4.6'
         'python-pytest-doctestplus>=1.0.0'
         'python-pytest-remotedata>=0.4.1'
         'python-pytest-arraydiff>=0.5'
         'python-pytest-astropy-header>=0.2.2'
         'python-pytest-filter-subpackage>=0.1.2'
         'python-pytest-cov>=2.3.1'
         'python-pytest-mock>=2.0'
         'python-pytest-skip-slow'
         'python-hypothesis>=5.1')
makedepends=('python-setuptools-scm' 'python-wheel' 'python-build' 'python-installer')
source=("https://files.pythonhosted.org/packages/source/${_pyname:0:1}/${_pyname}/${_pyname}-${pkgver}.tar.gz")
sha256sums=('0bdff1fa67a7856ec899c6f7810a86911253d76201a30822d7e4ef14b671bdc0')

build() {
    cd ${srcdir}/${_pyname}-${pkgver}

    python -m build --wheel --no-isolation
}

package() {
    cd ${srcdir}/${_pyname}-${pkgver}

    install -D -m644 LICENSE.rst -t "${pkgdir}/usr/share/licenses/${pkgname}"
    install -D -m644 README.rst -t "${pkgdir}/usr/share/doc/${pkgname}"
    python -m installer --destdir="${pkgdir}" dist/*.whl
}
