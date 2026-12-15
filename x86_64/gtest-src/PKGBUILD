# Maintainer: Kino <cybao292261@163.com>

pkgname=gtest-src
pkgver=1.18.0
pkgrel=1
pkgdesc='Google Test Source - C++ testing utility'
url='https://github.com/google/googletest'
arch=('x86_64')
license=('BSD-3-Clause')
depends=("gtest")
_srcname=googletest-${pkgver}
source=("${_srcname}.tar.gz::https://github.com/google/googletest/archive/v${pkgver}.tar.gz"
  "https://github.com/google/googletest/pull/4539.patch")
sha512sums=('ba0f5769ccf34acf1bc72d1f7e9ffb8202176d02b64f6f3d9047accfc0cf9026ff5a653d24935e2705fff8709566676452616c93ca0ca6277f1e21d79b58a10a'
            'b1130b7846f94db88ca57fd924c79d68579794e215e8dfeeb137a50639f58e53be1f9db003b05e8c703232175c46c23fb318d04623779322a741d2e197fbdd2a')
b2sums=('a01336022796128674b34068ae13ca3ae22feab3ad9fe25a94ff1e874954968ca2971c55b82d68066cf842a32c6f06645ea691920041838d40c84259f1b0bf4d'
        '84724d5894a5641208b311232fcc349fa10d2f0b3e183993fa8fb6c53eec45723b0bac453f9dc0a4dd55a7f76507eaca5fba882be7c0c984f4044398d4f4cc5a')

prepare() {
  cd ${srcdir}/${_srcname}
  sed -i "s|GOOGLETEST_VERSION 1.14.0|GOOGLETEST_VERSION ${pkgver}|g" $srcdir/4539.patch
  patch -Np1 -i "${srcdir}/4539.patch" || true
}

package() {
  cd ${_srcname}
  install -Dm 644 cmake/googletest-version.cmake -t "${pkgdir}/usr/src/cmake"
  install -Dm 644 LICENSE -t "${pkgdir}/usr/share/licenses/${pkgname}"
  install -Dm 644 README.md CONTRIBUTORS -t "${pkgdir}/usr/share/doc/${pkgname}"

  cd googletest
  install -Dm 644 cmake/* -t "${pkgdir}/usr/src/googletest/cmake"
  install -Dm 644 src/* -t "${pkgdir}/usr/src/googletest/src"
  install -Dm 644 CMakeLists.txt -t "${pkgdir}/usr/src/googletest"

  cd ../googlemock
  install -Dm 644 cmake/* -t "${pkgdir}/usr/src/gmock/cmake"
  install -Dm 644 src/* -t "${pkgdir}/usr/src/gmock/src"
  install -Dm 644 CMakeLists.txt -t "${pkgdir}/usr/src/gmock"

  sed -i 's|src/||' "${pkgdir}/usr/src/gmock/src/gmock-all.cc"
}
