# Maintainer: Mathieu Gunther <mathieu dot gunther at gmail dot com>
# Contributor: Piotr Zarycki <piotr.zarycki@gmail.com>
# Contributor: Mettacrawer <metta.crawler@gmail.com>
# Contributor: luizribeiro <luizribeiro@gmail.com>
# Contributor: max.bra <max dot bra dot gtalk at gmail dot com>
# Contributor: graysky <therealgraysky AT protonmail DOT com>

pkgname=pi-hole-ftl
_pkgname=FTL
_servicename=pihole-FTL
pkgver=6.9.1
pkgrel=2

# Upstream release metadata, used to stamp the version into the binary.
# Update both with every version bump.
_commit='c7990ff1a8668670d64315e00875e6111fb554fa'
_commit_date='2026-12-20 15:16:40 +0000'

# Bundled mbedTLS, 4.1 LTS branch: bump for every security release.
_mbedtlsver=4.1.2

arch=('i686' 'x86_64' 'arm' 'armv6h' 'armv7h' 'aarch64')
pkgdesc="The Pi-hole FTL engine"
url="https://github.com/pi-hole/FTL"
license=('EUPL-1.2' 'Apache-2.0')
# mbedTLS is linked statically: Arch's mbedtls 4.x is built without
# MBEDTLS_THREADING_C, which civetweb's mod_mbedtls.inl requires (#error
# otherwise).
# libnetfilter_conntrack and nftables: CMake links them whenever their headers
# are present, so they must be installed at build time and at run time.
depends=('nettle' 'gmp' 'libidn2' 'dbus' 'libnetfilter_conntrack'
         'nftables' 'pi-hole-web')
makedepends=('cmake' 'xxd')
conflicts=('dnsmasq')
provides=('dnsmasq')
install=$pkgname.install
backup=('etc/pihole/dhcp.leases')
source=("$pkgname-v$pkgver.tar.gz::https://github.com/pi-hole/FTL/archive/v$pkgver.tar.gz"
        "https://github.com/Mbed-TLS/mbedtls/releases/download/mbedtls-$_mbedtlsver/mbedtls-$_mbedtlsver.tar.bz2"
        "$pkgname.tmpfile"
        "$pkgname.sysuser"
        "$pkgname.service")
sha256sums=('7698705feac1eb69f25ed69f374cfe5e84428bd13bfd0c2e8da262c87835d3bd'
            '392215e5e4846df04e2f4c4516079303bd73edde837d8f3e68fb4d4d7ddf0126'
            '0feb4597a4afd9054553505d305b0feb7e1f6e1705b092561648ff37d0a2893c'
            'dd1d2a341e774d4e549373ae75604031b9af0ee44debcd71a89259d9110d2a77'
            'b8e81784ff08d3df0dd2b78303be8e9e4f84e8f143443e2e1661d9fa47da1976')

prepare() {
  cd "$srcdir"/"$_pkgname"-"$pkgver"
  # The "Update Gravity" API action hardcodes /usr/local/bin/pihole, but
  # pi-hole-core installs /usr/bin/pihole on Arch (web UI gravity update fails
  # with "server_error" otherwise).
  grep -q '"/usr/local/bin/pihole"' src/api/action.c
  sed -i 's|"/usr/local/bin/pihole"|"/usr/bin/pihole"|' src/api/action.c
  # SOURCE_ROOT is the absolute build path, compiled in only so the crash
  # backtrace can strip it from file names. With -ffile-prefix-map (build())
  # those names are already project-relative, so an empty prefix is correct.
  grep -q 'SOURCE_ROOT="${CMAKE_SOURCE_DIR}/"' src/CMakeLists.txt
  sed -i 's|SOURCE_ROOT="${CMAKE_SOURCE_DIR}/"|SOURCE_ROOT=""|' src/CMakeLists.txt

  # Both are needed for a thread-safe mbedTLS (see depends above).
  cd "$srcdir"/mbedtls-"$_mbedtlsver"
  sed -i -E 's,^//(#define MBEDTLS_THREADING_(C|PTHREAD))$,\1,' tf-psa-crypto/include/psa/crypto_config.h
  test "$(grep -cE '^#define MBEDTLS_THREADING_(C|PTHREAD)$' tf-psa-crypto/include/psa/crypto_config.h)" -eq 2
}

build() {
  # Static mbedTLS, installed into $srcdir/mbedtls only
  cd "$srcdir"
  rm -rf mbedtls mbedtls-build
  CFLAGS+=" -ffile-prefix-map=$srcdir/=" \
    cmake -S mbedtls-"$_mbedtlsver" -B mbedtls-build -Wno-dev \
      -DCMAKE_BUILD_TYPE=None \
      -DCMAKE_INSTALL_PREFIX="$srcdir/mbedtls" \
      -DCMAKE_INSTALL_LIBDIR=lib \
      -DENABLE_PROGRAMS=OFF \
      -DENABLE_TESTING=OFF
  cmake --build mbedtls-build
  cmake --install mbedtls-build

  cd "$srcdir"/"$_pkgname"-"$pkgver"

  # -isystem keeps FTL's -Werror from turning warnings inside the mbedTLS
  # headers into build failures.
  CFLAGS+=" -isystem $srcdir/mbedtls/include"

  # Keep the build directory out of the binary (__FILE__ strings, debug info):
  # paths become project-relative ("src/args.c").
  CFLAGS+=" -ffile-prefix-map=$srcdir/$_pkgname-$pkgver/="

  # GitHub release tarballs ship no .git directory, so gen_version.cmake's
  # fallback runs git in $srcdir and can pick up the AUR checkout above it
  # (producing e.g. vDev-f2a924d). These overrides are supported upstream.
  export GIT_BRANCH='master'
  export GIT_HASH="${_commit:0:8}"
  export GIT_VERSION="v$pkgver"
  export GIT_DATE="$_commit_date"
  export GIT_TAG="v$pkgver"

  # USE_READLINE=OFF: only the embedded Lua prompt would use it, and the
  # detection needs libtermcap, which Arch does not ship. Off on purpose rather
  # than by accident.
  # clean: a CMake cache left in $srcdir by an earlier build would keep its old
  # include paths.
  STATIC=false ./build.sh \
    "-DUSE_READLINE=OFF \
     -DLIBMBEDTLS=$srcdir/mbedtls/lib/libmbedtls.a \
     -DLIBMBEDX509=$srcdir/mbedtls/lib/libmbedx509.a \
     -DLIBMBEDCRYPTO=$srcdir/mbedtls/lib/libmbedcrypto.a" clean
}

package() {
  cd "$srcdir"
  install -Dm755 "$_pkgname"-$pkgver/pihole-FTL "${pkgdir}"/usr/bin/pihole-FTL

  install -Dm644 "$pkgname.tmpfile" "$pkgdir"/usr/lib/tmpfiles.d/$pkgname.conf
  install -Dm644 "$pkgname.sysuser" "$pkgdir"/usr/lib/sysusers.d/$pkgname.conf

  install -dm755 "$pkgdir"/etc/pihole
  install -Dm644 /dev/null "$pkgdir"/etc/pihole/dhcp.leases

  install -Dm644 "$pkgname.service" "$pkgdir"/usr/lib/systemd/system/$_servicename.service

  install -Dm644 "$_pkgname"-$pkgver/LICENSE "$pkgdir"/usr/share/licenses/$pkgname/LICENSE

  # dnsmasq drop-in: FTL embeds dnsmasq
  ln -s ./pihole-FTL "$pkgdir/usr/bin/dnsmasq"
}
