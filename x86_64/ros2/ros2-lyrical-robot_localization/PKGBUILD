# Maintainer: AutoUpdateBot <auto-update-bot@arch4edu.org>

_pkgname=robot_localization
pkgname=ros2-lyrical-robot_localization
pkgver=3.11.0
pkgrel=1
pkgdesc="ROS 2 package of nonlinear state estimation nodes (EKF/UKF) for mobile robots"
url="https://index.ros.org/p/robot_localization/"
arch=('x86_64')
license=('BSD-3-Clause')
depends=(
    'ros2-lyrical'
    'ros2-lyrical-angles'
    'ros2-lyrical-geographic_msgs'
    'ros2-lyrical-diagnostic_updater'
    'boost-libs'
    'eigen'
    'geographiclib'
)
makedepends=(
    'cmake'
    'boost'
    'ros2-lyrical-angles'
    'ros2-lyrical-geographic_msgs'
    'ros2-lyrical-diagnostic_updater'
)
source=("$_pkgname-$pkgver.tar.gz::https://github.com/cra-ros-pkg/robot_localization/archive/refs/tags/${pkgver}.tar.gz")
sha256sums=('9c816eeb80234324d2925bfa9c38480bdbeacf9e99a34dd2b0ad7ca6e526fdcc')

build() {
    source /opt/ros/lyrical/setup.bash

    export CFLAGS+=" -ffile-prefix-map=$srcdir=/usr/src/debug/$pkgname"
    export CXXFLAGS+=" -ffile-prefix-map=$srcdir=/usr/src/debug/$pkgname"

    cmake -B build -S "$srcdir/$_pkgname-$pkgver" \
        -DCMAKE_BUILD_TYPE='None' \
        -DCMAKE_INSTALL_PREFIX='/opt/ros/lyrical' \
        -DBUILD_TESTING=OFF \
        -Wno-dev
    cmake --build build
}

package() {
    DESTDIR="$pkgdir" cmake --install build
    install -Dm644 "$srcdir/$_pkgname-$pkgver/LICENSE" "$pkgdir/usr/share/licenses/$pkgname/LICENSE"
}
