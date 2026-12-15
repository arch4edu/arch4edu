# Maintainer: MrTorex <thehardworker@posteo.com>
# Contributor: Nobbele <realnobbele@gmail.com>
# Contributor: Oscar Morante <oscar@mooistudios.com>
# Contributor: sinasio <synasius@gmail.com>
# Contributor: Marius Glo <marius@mgl.dev>
# Contributor: Léo <aur@salut-c-leo.fr>

pkgname=unityhub
pkgver=4.0.3
pkgrel=1
pkgdesc="The Unity Hub is a standalone application that streamlines the way you find, download, and manage your Unity Projects and installations."
arch=('x86_64')
url="https://unity.com/"
license=('LicenseRef-Unity-Terms-of-Service')
depends=(
  'cpio'
  'fontconfig'
  'glibc'
  'hicolor-icon-theme'
  'libgcc'
  'libxcb'
  'libxkbcommon'
  'libxkbcommon-x11'
  'vulkan-icd-loader'
  'xdg-utils'
)
optdepends=(
  'vulkan-driver: hardware-accelerated Vulkan rendering (e.g. mesa, nvidia-utils)'
  'libxml2-legacy: required by Unity Editor versions prior to 6000.6.3f1'
)
conflicts=('unityhub-beta')
options=('!strip' '!debug')
source=(
  "$pkgname-$pkgver.deb::https://hub-dist.unity3d.com/artifactory/hub-debian-prod-local/pool/main/u/unity/unityhub_amd64/UnityHubSetup-$pkgver-amd64.deb"
)
sha256sums=('82715af6df49e75053b5b6755b3a67b118138ceba0fe5dbe5b19de842de975fc')

package() {
  tar -xf "$srcdir/data.tar.zst" -C "$pkgdir/"

  install -Dm644 "$pkgdir/usr/share/doc/unityhub/copyright" \
    "$pkgdir/usr/share/licenses/$pkgname/LICENSE"

  rm -rf "$pkgdir/usr/share/doc"
}
