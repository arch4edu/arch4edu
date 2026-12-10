# Maintainer: crimist <aur at crim dot ist>
# Contributor: Nathan Henrie <nate@n8henrie.com>
# Contributor: Andrew Chen <andrew@xortux.com>

_target=arm-none-linux-gnueabihf
pkgname=${_target}-toolchain-bin
pkgver=16.2.rel1
pkgrel=1
pkgdesc="GNU Toolchain for the Cortex-A Family"
arch=('x86_64' 'aarch64')
url="https://gitlab.arm.com/tooling/gnu-toolchains-for-arm"
license=('GPL' 'LGPL')
depends=(binutils)
options=(!emptydirs !strip staticlibs)
_sourceurl="https://gitlab.arm.com/api/v4/projects/tooling%2Fgnu-toolchains-for-arm/packages/generic/gnu-toolchain/${pkgver}"
source_x86_64=("${_sourceurl}/arm-gnu-toolchain-${pkgver}-x86_64-${_target}.tar.xz")
source_aarch64=("${_sourceurl}/arm-gnu-toolchain-${pkgver}-aarch64-${_target}.tar.xz")
sha256sums_x86_64=('bdc97c12025d655cbfd07333773f8b1b9ad15519e72e057f7634e3dfe5898bfc')
sha256sums_aarch64=('dc4c4523c1a071ee48f8f12c768c17a5a41b8c9936bd7b0f5e798789475be3e5')

package() {
  mkdir -p ${pkgdir}/usr
  cp -a "${srcdir}/arm-gnu-toolchain-${pkgver}-${CARCH}-${_target}/"* "${pkgdir}/usr"

  mkdir -p "$pkgdir/usr/share/licenses/$pkgname/"
  mv ${pkgdir}/usr/license.txt "$pkgdir/usr/share/licenses/$pkgname/LICENSE"
  rm -f ${pkgdir}/usr/*-manifest.txt
  rm -rf ${pkgdir}/usr/lib64
  rm -rf ${pkgdir}/usr/include
  rm -rf ${pkgdir}/usr/share/{doc,gcc-*,gdb,info,locale}
  rm -rf ${pkgdir}/usr/share/man/{man5,man7}
  rm -rf ${pkgdir}/usr/lib/bfd-plugins/libdep.so
}
