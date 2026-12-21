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
pkgrel=1

# Upstream release metadata, used to stamp the version into the binary.
# Update both with every version bump.
_commit='c7990ff1a8668670d64315e00875e6111fb554fa'
_commit_date='2026-12-20 15:16:40 +0000'

arch=('i686' 'x86_64' 'arm' 'armv6h' 'armv7h' 'aarch64')
pkgdesc="The Pi-hole FTL engine"
url="https://github.com/pi-hole/FTL"
license=('EUPL-1.2')
# mbedtls3: Arch's mbedtls 4.x is built without MBEDTLS_THREADING_C, which
# civetweb's mod_mbedtls.inl requires (#error otherwise).
# libnetfilter_conntrack and nftables: CMake links them whenever their headers
# are present, so they must be installed at build time and at run time.
depends=('nettle' 'gmp' 'mbedtls3' 'libidn2' 'dbus' 'libnetfilter_conntrack'
         'nftables' 'pi-hole-web')
makedepends=('cmake' 'xxd')
conflicts=('dnsmasq')
provides=('dnsmasq')
install=$pkgname.install
backup=('etc/pihole/dhcp.leases')
source=("$pkgname-v$pkgver.tar.gz::https://github.com/pi-hole/FTL/archive/v$pkgver.tar.gz"
        "$pkgname.tmpfile"
        "$pkgname.sysuser"
        "$pkgname.service")
sha256sums=('7698705feac1eb69f25ed69f374cfe5e84428bd13bfd0c2e8da262c87835d3bd'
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
  # x509.c targets the mbedtls 4.x API, where PSA supplies the randomness. With
  # mbedtls3, writing and parsing need an RNG (signing, blinding): pass PSA's.
  # NULL here made every certificate generation fail, and with it the web
  # server on installs that have no /etc/pihole/tls.pem yet.
  grep -q '# include <mbedtls/oid.h>' src/webserver/x509.c
  sed -i 's|# include <mbedtls/oid.h>|&\n# include <mbedtls/psa_util.h>|' src/webserver/x509.c
  sed -i 's/mbedtls_x509write_crt_pem(\([^,]*\), \([^,]*\), sizeof(\([^)]*\)))/mbedtls_x509write_crt_pem(\1, \2, sizeof(\3), mbedtls_psa_get_random, MBEDTLS_PSA_RANDOM_STATE)/g' src/webserver/x509.c
  sed -i 's/mbedtls_pk_parse_keyfile(\([^,]*\), \([^,]*\), NULL);/mbedtls_pk_parse_keyfile(\1, \2, NULL, mbedtls_psa_get_random, MBEDTLS_PSA_RANDOM_STATE);/g' src/webserver/x509.c
  test "$(grep -c 'mbedtls_psa_get_random, MBEDTLS_PSA_RANDOM_STATE' src/webserver/x509.c)" -eq 3
}

build() {
  cd "$srcdir"/"$_pkgname"-"$pkgver"

  # mbedtls3 lives in a parallel include tree. -isystem keeps FTL's -Werror
  # from turning warnings inside the mbedTLS headers into build failures.
  CFLAGS+=" -isystem /usr/include/mbedtls3"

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
  STATIC=false ./build.sh \
    "-DUSE_READLINE=OFF \
     -DLIBMBEDTLS=/usr/lib/mbedtls3/libmbedtls.so \
     -DLIBMBEDX509=/usr/lib/mbedtls3/libmbedx509.so \
     -DLIBMBEDCRYPTO=/usr/lib/mbedtls3/libmbedcrypto.so"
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
