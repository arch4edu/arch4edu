# Maintainer: AutoUpdateBot <auto-update-bot@arch4edu.org>

_pkgname=behaviortree_cpp
pkgname=ros2-lyrical-behaviortree_cpp
pkgver=4.11.2
pkgrel=1
pkgdesc="Behavior Trees library for task planning and execution (v4, for ROS 2 Lyrical)"
url="https://index.ros.org/p/behaviortree_cpp/"
arch=('x86_64')
license=('MIT')
depends=('ros2-lyrical' 'sqlite' 'zeromq' 'tinyxml2')
makedepends=('cmake' 'cppzmq')
source=("$_pkgname-$pkgver.tar.gz::https://github.com/BehaviorTree/BehaviorTree.CPP/archive/refs/tags/${pkgver}.tar.gz")
sha256sums=('f7859d7352fb3d9f587c9949f9292da638263a7bd4319404f74bd4bbb2bbd543')

_srcname="BehaviorTree.CPP-$pkgver"

build() {
    source /opt/ros/lyrical/setup.bash

    export CFLAGS+=" -ffile-prefix-map=$srcdir=/usr/src/debug/$pkgname"
    export CXXFLAGS+=" -ffile-prefix-map=$srcdir=/usr/src/debug/$pkgname"

    cmake -B build -S "$srcdir/$_srcname" \
        -DCMAKE_BUILD_TYPE='None' \
        -DCMAKE_INSTALL_PREFIX='/opt/ros/lyrical' \
        -DBUILD_TESTING=OFF \
        -DBTCPP_EXAMPLES=OFF \
        -DBTCPP_UNIT_TESTS=OFF \
        -Wno-dev
    cmake --build build
}

package() {
    DESTDIR="$pkgdir" cmake --install build
    install -Dm644 "$srcdir/$_srcname/LICENSE" "$pkgdir/usr/share/licenses/$pkgname/LICENSE"
}
