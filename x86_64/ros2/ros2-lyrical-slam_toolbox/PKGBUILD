# Maintainer: AutoUpdateBot <auto-update-bot@arch4edu.org>

_pkgname=slam_toolbox
pkgname=ros2-lyrical-slam_toolbox
pkgver=2.10.0
pkgrel=1
pkgdesc="Slam Toolbox for lifelong mapping and localization in potentially massive maps with ROS 2 Lyrical"
url="https://github.com/SteveMacenski/slam_toolbox"
arch=('x86_64')
license=('LGPL-2.1-only')
depends=(
    'ros2-lyrical'
    'ros2-lyrical-bond'
    'ros2-lyrical-bondcpp'
    'ceres-solver'
    'suitesparse'
    'boost-libs'
    'onetbb'
    'qt6-base'
    'eigen'
)
makedepends=('cmake' 'boost')
source=("$pkgname-$pkgver.tar.gz::https://github.com/SteveMacenski/slam_toolbox/archive/refs/tags/${pkgver}.tar.gz")
sha256sums=('0d5c4333ddfb273148cbd492b6e2377e12327c51cf31c5bc56e67d247b3a7869')

prepare() {
    # G2O is find_package(... REQUIRED) but never linked or included in 2.8.5,
    # and g2o is not packaged; drop the vestigial hard requirement.
    sed -i '/find_package(G2O REQUIRED)/d' "$_pkgname-$pkgver/CMakeLists.txt"
}

build() {
    source /opt/ros/lyrical/setup.bash

    # Compiled nodes embed __FILE__ build paths.
    export CFLAGS+=" -ffile-prefix-map=$srcdir=/usr/src/debug/$pkgname"
    export CXXFLAGS+=" -ffile-prefix-map=$srcdir=/usr/src/debug/$pkgname"
    # karto_sdk relies on EIGEN3_INCLUDE_DIRS which is empty on Arch; add the path explicitly.
    export CXXFLAGS+=" -I/usr/include/eigen3"

    cmake -B build -S "$_pkgname-$pkgver" \
        -DCMAKE_BUILD_TYPE='None' \
        -DCMAKE_INSTALL_PREFIX='/opt/ros/lyrical' \
        -DBUILD_TESTING=OFF \
        -Wno-dev
    cmake --build build
}

package() {
    DESTDIR="$pkgdir" cmake --install build

    install -Dm644 "$_pkgname-$pkgver/LICENSE" \
        "$pkgdir/usr/share/licenses/$pkgname/LICENSE"
}
