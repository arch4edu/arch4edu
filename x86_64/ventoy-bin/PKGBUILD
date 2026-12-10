# Maintainer: DuckSoft <realducksoft at gmail dot com>
# Co-Maintainer: Mark Wagie <mark dot wagie at proton dot me>
# Contributor: KokaKiwi <kokakiwi+aur@kokakiwi.net>

pkgname=ventoy-bin
pkgver=1.1.19
pkgrel=2
pkgdesc="A new bootable USB solution"
arch=('aarch64' 'i686' 'x86_64')
url="http://www.ventoy.net"
license=('GPL-3.0-or-later')
depends=(
  'bash'
  'dosfstools'
  'util-linux'
  'which'
  'xz'
)
optdepends=(
  'e2fsprogs: EXT partition support'
  'gtk3: GTK3 GUI'
  'ntfsprogs: NTFS partition support'
  'parted: Primary partitioning tool'
  'qt5-base: Qt5 GUI'
  'polkit: run GUI from application menu'
  'xfsprogs: XFS partition support'
)
provides=("${pkgname%-bin}")
conflicts=("${pkgname%-bin}")
install="${pkgname%-bin}.install"
source=("https://github.com/ventoy/Ventoy/releases/download/v${pkgver}/${pkgname%-bin}-${pkgver}-linux.tar.gz"
        "${pkgname%-bin}"
        "${pkgname%-bin}gui"
        "${pkgname%-bin}web"
        "${pkgname%-bin}plugson"
        "${pkgname%-bin}-persistent"
        "${pkgname%-bin}-extend-persistent"
        "${pkgname%-bin}.desktop"
        'Ventoy2Disk.gtk3.desktop'
        'Ventoy2Disk.qt5.desktop'
        'sanitize.patch')
sha256sums=('7eaa775fc5ecaef75ee81b5f0e98c976560db8e1d4032190ea8d70144da1e4a9'
            '1ad5d314e02b84127a5a59f3871eb1d28617218cad07cde3eeddcac391473000'
            '0215dbaf2095f5eeb2d40d9731268ed724790565e1dcaad67ffa4af80b5d8330'
            'c3d4463a878a89d96e5f0bc4e1a43e48f27af5965bd4c977567695d7cf91fe5f'
            '1bbe66b52398be96402604562bddb5c9fbebfe345f0de184709e1c74086f2be6'
            '51029745da197dded6e007aee3f30f7ea1aa6e898172a6ea176cc2f3a842d0ff'
            '00dec31721a052d5e6c928e3b38b870959bdb42188f34717898d99c0cef950df'
            '22225d48023806d0d15e059216ef4921de70cdb78348630be109fa9c669e2900'
            '8ed21c8c8a48d63ed96800f343364fcb676c6e468ae70364748d6b09e03b8af4'
            '457ef816b4c578364ad1308dcdc9047d8d12f6dd8f93dcf78b36d13db5a691e3'
            '62aaef42c3c701307fa078deda00d7fb15bd3f67c0c28f101b3fecaf01ba2efa')

prepare() {
  cd "${pkgname%-bin}-$pkgver"

  # Decompress tools
  pushd "tool/${CARCH}"
  for file in *.xz; do
    xzcat "${file}" > "${file%.xz}"
    chmod +x "${file%.xz}"
  done

  # Cleanup .xz crap
  rm -fv ./*.xz
  popd

  # Apply sanitize patch
  patch --verbose -Np1 -i "$srcdir/sanitize.patch"

  # Log location
  sed -i 's|log\.txt|/var/log/ventoy.log|g' \
    WebUI/static/js/languages.js tool/languages.json tool/VentoyWorker.sh
  sed -i 's|\./log\.txt|/var/log/ventoy.log|g' \
    Ventoy2Disk.sh tool/{ventoy_lib,VentoyWorker}.sh

  # Non-POSIX compliant scripts
  sed -i 's|bin/sh|usr/bin/env bash|g' \
    {Ventoy2Disk,VentoyVlnk,tool/{create_ventoy_iso_part_dm,ventoy_lib,VentoyWorker}}.sh

  # Clean up unused binaries
  # Preserving mkexfatfs and mount.exfat-fuse because exfatprogs is incompatible
  for binary in xzcat hexdump; do
    rm -fv "tool/${CARCH}/${binary}"
  done

  # Correct package name containing ntfsresize
  sed -i 's/ntfs-3g/ntfsprogs/g' tool/VentoyWorker.sh
}

package() {
  cd "${pkgname%-bin}-$pkgver"
  install -Dm644 -vt      "$pkgdir/opt/${pkgname%-bin}/boot/"            boot/*
  install -Dm644 -vt      "$pkgdir/opt/${pkgname%-bin}/${pkgname%-bin}/" "${pkgname%-bin}"/*
  install -Dm755 -vt      "$pkgdir/opt/${pkgname%-bin}/tool/"            tool/*.{cer,glade,json,sh,xz}
  install -Dm755 -vt      "$pkgdir/opt/${pkgname%-bin}/tool/${CARCH}/"   "tool/${CARCH}"/*
  install -Dm755 -vt      "$pkgdir/opt/${pkgname%-bin}/"                 *.sh
  cp --no-preserve=o -avt "$pkgdir/opt/${pkgname%-bin}/"                 plugin WebUI

  install -Dm755 "VentoyGUI.$CARCH" -vt "$pkgdir/opt/${pkgname%-bin}"
  install -Dm644 WebUI/static/img/VentoyLogo.png -v "$pkgdir/usr/share/pixmaps/${pkgname%-bin}.png"
  install -Dm644 "$srcdir/${pkgname%-bin}.desktop" -vt "$pkgdir/usr/share/applications"

  # Hidden desktop files to match StartupWMClass for Gtk & Qt GUI
  install -Dm644 "$srcdir"/Ventoy2Disk.{gtk3,qt5}.desktop -vt "$pkgdir/usr/share/applications/"

  # Link system binaries
  for binary in xzcat hexdump; do
    ln -svf "/usr/bin/${binary}" "$pkgdir/opt/${pkgname%-bin}/tool/${CARCH}/"
  done

  install -Dm755 "$srcdir/${pkgname%-bin}"{,gui,web,plugson,-{,extend-}persistent} -vt "$pkgdir"/usr/bin/

  # Remove Gtk 2 files
  if [ "${CARCH}" == "x86_64" ]; then
    rm "$pkgdir/opt/${pkgname%-bin}/tool/${CARCH}/Ventoy2Disk.gtk2"
  fi
}
