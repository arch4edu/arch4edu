# Maintainer: AutoUpdateBot <auto-update-bot@arch4edu.org>

pkgbase=ros2-lyrical-navigation2
pkgname=(
    'ros2-lyrical-costmap_queue'
    'ros2-lyrical-dwb_core'
    'ros2-lyrical-dwb_critics'
    'ros2-lyrical-dwb_msgs'
    'ros2-lyrical-dwb_plugins'
    'ros2-lyrical-nav2_amcl'
    'ros2-lyrical-nav2_behavior_tree'
    'ros2-lyrical-nav2_behaviors'
    'ros2-lyrical-nav2_bringup'
    'ros2-lyrical-nav2_bt_navigator'
    'ros2-lyrical-nav2_collision_monitor'
    'ros2-lyrical-nav2_common'
    'ros2-lyrical-nav2_constrained_smoother'
    'ros2-lyrical-nav2_controller'
    'ros2-lyrical-nav2_core'
    'ros2-lyrical-nav2_costmap_2d'
    'ros2-lyrical-nav2_dwb_controller'
    'ros2-lyrical-nav2_graceful_controller'
    'ros2-lyrical-nav2_lifecycle_manager'
    'ros2-lyrical-nav2_loopback_sim'
    'ros2-lyrical-nav2_map_server'
    'ros2-lyrical-nav2_mppi_controller'
    'ros2-lyrical-nav2_msgs'
    'ros2-lyrical-nav2_navfn_planner'
    'ros2-lyrical-nav2_planner'
    'ros2-lyrical-nav2_regulated_pure_pursuit_controller'
    'ros2-lyrical-nav2_rotation_shim_controller'
    'ros2-lyrical-nav2_ros_common'
    'ros2-lyrical-nav2_route'
    'ros2-lyrical-nav2_rviz_plugins'
    'ros2-lyrical-nav2_simple_commander'
    'ros2-lyrical-nav2_smac_planner'
    'ros2-lyrical-nav2_smoother'
    'ros2-lyrical-nav2_system_tests'
    'ros2-lyrical-nav2_theta_star_planner'
    'ros2-lyrical-nav2_util'
    'ros2-lyrical-nav2_velocity_smoother'
    'ros2-lyrical-nav2_voxel_grid'
    'ros2-lyrical-nav2_waypoint_follower'
    'ros2-lyrical-nav_2d_msgs'
    'ros2-lyrical-nav_2d_utils'
    'ros2-lyrical-navigation2'
    'ros2-lyrical-opennav_docking'
    'ros2-lyrical-opennav_docking_bt'
    'ros2-lyrical-opennav_docking_core'
    'ros2-lyrical-opennav_following'
)
pkgver=1.5.4
pkgrel=1
pkgdesc="Navigation2 framework for ROS 2 Lyrical"
url="https://github.com/ros-navigation/navigation2"
arch=('x86_64')
license=('Apache-2.0')
depends=('ros2-lyrical')
makedepends=(
    'cmake'
    'licenses'
    'python-colcon-common-extensions'
    'benchmark'
    'boost'
    'ceres-solver'
    'eigen'
    'graphicsmagick'
    'nanoflann'
    'nlohmann-json'
    'ompl'
    'opencv4'
    'openmp'
    'python-yaml'
    'yaml-cpp'
    'qt6-base'
    'qt6-scxml'
    'ros2-lyrical-angles'
    'ros2-lyrical-backward_ros'
    'ros2-lyrical-behaviortree_cpp'
    'ros2-lyrical-bond'
    'ros2-lyrical-bondcpp'
    'ros2-lyrical-cv_bridge'
    'ros2-lyrical-diagnostic_updater'
    'ros2-lyrical-geographic_msgs'
    'ros2-lyrical-robot_localization'
    'xsimd'
    'xtensor'
    'xtl'
)
source=("$pkgbase-$pkgver.tar.gz::https://github.com/ros-navigation/navigation2/archive/refs/tags/${pkgver}.tar.gz")
sha256sums=('29be810c6b0403c24173f41d7d4bd41f279ca9739da80ca9afdaf244d3481171')

_srcname="navigation2-$pkgver"

prepare() {
    # The BSD notice only exists as a comment at the top of dwb_core/exceptions.hpp.
    sed -n '2,32p' "$_srcname/nav2_dwb_controller/dwb_core/include/dwb_core/exceptions.hpp" | \
        sed 's/^ *\* *//' > "$srcdir/LICENSE.BSD-3-Clause"

    # Arch's OpenCV4 config exports an empty include directory; add it explicitly
    # and link the imported OpenCV4 libraries selected via -DOpenCV_DIR.
    sed -i '/^add_library(photo_at_waypoint SHARED plugins\/photo_at_waypoint.cpp)$/a\
target_include_directories(photo_at_waypoint PRIVATE /usr/include/opencv4)\
target_link_libraries(photo_at_waypoint PUBLIC ${OpenCV_LIBRARIES})' \
        "$_srcname/nav2_waypoint_follower/CMakeLists.txt"
}

build() {
    source /opt/ros/lyrical/setup.bash

    export CFLAGS+=" -ffile-prefix-map=$srcdir=/usr/src/debug/$pkgbase"
    export CXXFLAGS+=" -ffile-prefix-map=$srcdir=/usr/src/debug/$pkgbase -Wno-error=null-dereference"
    export CMAKE_BUILD_PARALLEL_LEVEL=2

    cd "$srcdir/$_srcname"
    colcon build \
        --executor sequential \
        --install-base "$srcdir/install" \
        --cmake-args -DCMAKE_BUILD_TYPE=None -DOpenCV_DIR=/usr/lib/cmake/opencv4 -DBUILD_TESTING=OFF -Wno-dev
}

_install_sub() {
    local sub="$1"
    install -d "$pkgdir/opt/ros/lyrical"
    cp -a "$srcdir/install/$sub/." "$pkgdir/opt/ros/lyrical/"
    rm -f "$pkgdir/opt/ros/lyrical"/COLCON_IGNORE \
          "$pkgdir/opt/ros/lyrical"/.colcon_install_layout \
          "$pkgdir/opt/ros/lyrical"/setup.* \
          "$pkgdir/opt/ros/lyrical"/local_setup.* \
          "$pkgdir/opt/ros/lyrical"/_local_setup_util_*.py \
          "$pkgdir/opt/ros/lyrical"/colcon-core-package-selection* 2>/dev/null
    grep -rIl "$srcdir/install" "$pkgdir/opt/ros/lyrical" 2>/dev/null | \
        xargs -r -n 10 -- sed -i "s|$srcdir/install/[^/:]*|/opt/ros/lyrical|g"
    find "$pkgdir/opt/ros/lyrical" -type d -name __pycache__ -prune -exec rm -rf {} +
    install -d "$pkgdir/usr/share/licenses/$pkgname"
    case "$sub" in
        nav2_amcl)
            install -Dm644 /usr/share/licenses/spdx/LGPL-2.1-or-later.txt "$pkgdir/usr/share/licenses/$pkgname/LICENSE"
            ;;
        nav2_mppi_controller)
            install -Dm644 "$srcdir/$_srcname/nav2_mppi_controller/LICENSE.md" "$pkgdir/usr/share/licenses/$pkgname/LICENSE"
            ;;
        nav2_costmap_2d|nav2_map_server|nav2_navfn_planner|nav2_util)
            install -Dm644 "$srcdir/$_srcname/nav2_docking/LICENSE" "$pkgdir/usr/share/licenses/$pkgname/LICENSE.Apache-2.0"
            install -Dm644 "$srcdir/LICENSE.BSD-3-Clause" "$pkgdir/usr/share/licenses/$pkgname/LICENSE.BSD-3-Clause"
            ;;
        costmap_queue|dwb_core|dwb_critics|dwb_msgs|dwb_plugins|nav_2d_msgs|nav_2d_utils|nav2_voxel_grid)
            install -Dm644 "$srcdir/LICENSE.BSD-3-Clause" "$pkgdir/usr/share/licenses/$pkgname/LICENSE"
            ;;
        *)
            install -Dm644 "$srcdir/$_srcname/nav2_docking/LICENSE" "$pkgdir/usr/share/licenses/$pkgname/LICENSE"
            ;;
    esac
}

package_ros2-lyrical-costmap_queue() {
    license=('BSD-3-Clause')
    depends=(
        'ros2-lyrical'
        'ros2-lyrical-nav2_costmap_2d'
        'ros2-lyrical-nav2_common'
    )
    _install_sub costmap_queue
}

package_ros2-lyrical-dwb_core() {
    license=('BSD-3-Clause')
    depends=(
        'ros2-lyrical'
        'ros2-lyrical-dwb_msgs'
        'ros2-lyrical-nav2_costmap_2d'
        'ros2-lyrical-nav_2d_utils'
        'ros2-lyrical-nav2_util'
        'ros2-lyrical-nav2_core'
        'ros2-lyrical-nav2_common'
        'ros2-lyrical-nav_2d_msgs'
        'ros2-lyrical-nav2_ros_common'
    )
    _install_sub dwb_core
}

package_ros2-lyrical-dwb_critics() {
    license=('BSD-3-Clause')
    depends=(
        'ros2-lyrical'
        'ros2-lyrical-angles'
        'ros2-lyrical-nav2_costmap_2d'
        'ros2-lyrical-nav2_util'
        'ros2-lyrical-costmap_queue'
        'ros2-lyrical-dwb_core'
        'ros2-lyrical-nav_2d_msgs'
        'ros2-lyrical-nav_2d_utils'
        'ros2-lyrical-nav2_common'
        'ros2-lyrical-nav2_ros_common'
        'ros2-lyrical-dwb_msgs'
    )
    _install_sub dwb_critics
}

package_ros2-lyrical-dwb_msgs() {
    license=('BSD-3-Clause')
    depends=(
        'ros2-lyrical'
        'ros2-lyrical-nav_2d_msgs'
    )
    _install_sub dwb_msgs
}

package_ros2-lyrical-dwb_plugins() {
    license=('BSD-3-Clause')
    depends=(
        'ros2-lyrical'
        'ros2-lyrical-angles'
        'ros2-lyrical-dwb_core'
        'ros2-lyrical-nav_2d_msgs'
        'ros2-lyrical-nav_2d_utils'
        'ros2-lyrical-nav2_util'
        'ros2-lyrical-nav2_common'
        'ros2-lyrical-nav2_ros_common'
        'ros2-lyrical-dwb_msgs'
    )
    _install_sub dwb_plugins
}

package_ros2-lyrical-nav2_amcl() {
    license=('LGPL-2.1-or-later')
    depends=(
        'ros2-lyrical'
        'ros2-lyrical-nav2_util'
        'ros2-lyrical-nav2_msgs'
        'ros2-lyrical-nav2_common'
        'ros2-lyrical-nav2_ros_common'
        'ros2-lyrical-backward_ros'
        'ros2-lyrical-bondcpp'
        'orocos-kdl'
    )
    _install_sub nav2_amcl
}

package_ros2-lyrical-nav2_behavior_tree() {
    license=('Apache-2.0')
    depends=(
        'ros2-lyrical'
        'ros2-lyrical-behaviortree_cpp'
        'ros2-lyrical-nav2_msgs'
        'ros2-lyrical-nav2_util'
        'ros2-lyrical-nav2_common'
        'ros2-lyrical-nav2_ros_common'
        'ros2-lyrical-backward_ros'
    )
    _install_sub nav2_behavior_tree
}

package_ros2-lyrical-nav2_behaviors() {
    license=('Apache-2.0')
    depends=(
        'ros2-lyrical'
        'ros2-lyrical-nav2_behavior_tree'
        'ros2-lyrical-nav2_util'
        'ros2-lyrical-nav2_msgs'
        'ros2-lyrical-nav2_costmap_2d'
        'ros2-lyrical-nav2_core'
        'ros2-lyrical-nav2_common'
        'ros2-lyrical-nav2_ros_common'
        'ros2-lyrical-backward_ros'
        'ros2-lyrical-bondcpp'
    )
    _install_sub nav2_behaviors
}

package_ros2-lyrical-nav2_bringup() {
    arch=('any')
    license=('Apache-2.0')
    depends=(
        'ros2-lyrical'
        'ros2-lyrical-navigation2'
        'ros2-lyrical-nav2_common'
        'ros2-lyrical-slam_toolbox'
        'ros2-lyrical-nav2_loopback_sim'
    )
    _install_sub nav2_bringup
}

package_ros2-lyrical-nav2_bt_navigator() {
    license=('Apache-2.0')
    depends=(
        'ros2-lyrical'
        'ros2-lyrical-behaviortree_cpp'
        'ros2-lyrical-nav2_behavior_tree'
        'ros2-lyrical-nav2_msgs'
        'ros2-lyrical-nav2_util'
        'ros2-lyrical-nav2_core'
        'ros2-lyrical-nav2_common'
        'ros2-lyrical-nav2_ros_common'
        'ros2-lyrical-backward_ros'
        'ros2-lyrical-bondcpp'
    )
    _install_sub nav2_bt_navigator
}

package_ros2-lyrical-nav2_collision_monitor() {
    license=('Apache-2.0')
    depends=(
        'ros2-lyrical'
        'ros2-lyrical-nav2_common'
        'ros2-lyrical-nav2_util'
        'ros2-lyrical-nav2_costmap_2d'
        'ros2-lyrical-nav2_msgs'
        'ros2-lyrical-nav2_ros_common'
        'ros2-lyrical-backward_ros'
        'ros2-lyrical-bondcpp'
        'orocos-kdl'
    )
    _install_sub nav2_collision_monitor
}

package_ros2-lyrical-nav2_common() {
    arch=('any')
    license=('Apache-2.0')
    depends=(
        'ros2-lyrical'
        'python-yaml'
    )
    _install_sub nav2_common
}

package_ros2-lyrical-nav2_constrained_smoother() {
    license=('Apache-2.0')
    depends=(
        'ros2-lyrical'
        'ros2-lyrical-nav2_common'
        'ros2-lyrical-angles'
        'ros2-lyrical-nav2_util'
        'ros2-lyrical-nav2_msgs'
        'ros2-lyrical-nav2_costmap_2d'
        'ros2-lyrical-nav2_core'
        'ceres-solver'
        'ros2-lyrical-nav2_ros_common'
    )
    _install_sub nav2_constrained_smoother
}

package_ros2-lyrical-nav2_controller() {
    license=('Apache-2.0')
    depends=(
        'ros2-lyrical'
        'ros2-lyrical-angles'
        'ros2-lyrical-nav2_util'
        'ros2-lyrical-nav2_msgs'
        'ros2-lyrical-nav_2d_utils'
        'ros2-lyrical-nav2_costmap_2d'
        'ros2-lyrical-nav_2d_msgs'
        'ros2-lyrical-nav2_core'
        'ros2-lyrical-nav2_common'
        'ros2-lyrical-nav2_ros_common'
        'ros2-lyrical-backward_ros'
        'ros2-lyrical-bondcpp'
    )
    _install_sub nav2_controller
}

package_ros2-lyrical-nav2_core() {
    license=('Apache-2.0')
    depends=(
        'ros2-lyrical'
        'ros2-lyrical-nav2_costmap_2d'
        'ros2-lyrical-nav2_util'
        'ros2-lyrical-nav2_behavior_tree'
        'ros2-lyrical-nav2_common'
    )
    _install_sub nav2_core
}

package_ros2-lyrical-nav2_costmap_2d() {
    license=('BSD-3-Clause' 'Apache-2.0')
    depends=(
        'ros2-lyrical'
        'ros2-lyrical-nav2_msgs'
        'ros2-lyrical-nav2_util'
        'ros2-lyrical-nav2_voxel_grid'
        'ros2-lyrical-angles'
        'ros2-lyrical-nav2_common'
        'ros2-lyrical-nav2_ros_common'
        'ros2-lyrical-backward_ros'
        'orocos-kdl'
    )
    _install_sub nav2_costmap_2d
}

package_ros2-lyrical-nav2_dwb_controller() {
    license=('Apache-2.0')
    depends=(
        'ros2-lyrical'
        'ros2-lyrical-costmap_queue'
        'ros2-lyrical-dwb_core'
        'ros2-lyrical-dwb_critics'
        'ros2-lyrical-dwb_msgs'
        'ros2-lyrical-dwb_plugins'
        'ros2-lyrical-nav_2d_msgs'
        'ros2-lyrical-nav_2d_utils'
    )
    _install_sub nav2_dwb_controller
}

package_ros2-lyrical-nav2_graceful_controller() {
    license=('Apache-2.0')
    depends=(
        'ros2-lyrical'
        'ros2-lyrical-nav2_common'
        'ros2-lyrical-nav2_core'
        'ros2-lyrical-nav2_util'
        'ros2-lyrical-nav2_costmap_2d'
        'ros2-lyrical-nav2_msgs'
        'ros2-lyrical-nav_2d_utils'
        'ros2-lyrical-angles'
        'ros2-lyrical-nav2_ros_common'
        'orocos-kdl'
    )
    _install_sub nav2_graceful_controller
}

package_ros2-lyrical-nav2_lifecycle_manager() {
    license=('Apache-2.0')
    depends=(
        'ros2-lyrical'
        'ros2-lyrical-nav2_msgs'
        'ros2-lyrical-nav2_util'
        'ros2-lyrical-bondcpp'
        'ros2-lyrical-diagnostic_updater'
        'ros2-lyrical-nav2_common'
        'ros2-lyrical-nav2_ros_common'
        'ros2-lyrical-backward_ros'
    )
    _install_sub nav2_lifecycle_manager
}

package_ros2-lyrical-nav2_loopback_sim() {
    license=('Apache-2.0')
    depends=(
        'ros2-lyrical'
        'ros2-lyrical-nav2_simple_commander'
        'python-transforms3d'
        'ros2-lyrical-nav2_ros_common'
        'ros2-lyrical-nav2_util'
        'ros2-lyrical-backward_ros'
        'ros2-lyrical-bondcpp'
    )
    _install_sub nav2_loopback_sim
}

package_ros2-lyrical-nav2_map_server() {
    license=('Apache-2.0' 'BSD-3-Clause')
    depends=(
        'ros2-lyrical'
        'ros2-lyrical-nav2_msgs'
        'ros2-lyrical-nav2_util'
        'graphicsmagick'
        'ros2-lyrical-nav2_common'
        'ros2-lyrical-nav2_ros_common'
        'ros2-lyrical-backward_ros'
        'ros2-lyrical-bondcpp'
        'yaml-cpp'
    )
    _install_sub nav2_map_server
}

package_ros2-lyrical-nav2_mppi_controller() {
    license=('MIT')
    depends=(
        'ros2-lyrical'
        'ros2-lyrical-nav2_common'
        'ros2-lyrical-nav2_core'
        'ros2-lyrical-nav2_util'
        'ros2-lyrical-nav2_costmap_2d'
        'ros2-lyrical-nav2_msgs'
        'xtensor'
        'openmp'
        'benchmark'
        'xsimd'
        'ros2-lyrical-nav2_ros_common'
    )
    _install_sub nav2_mppi_controller
}

package_ros2-lyrical-nav2_msgs() {
    license=('Apache-2.0')
    depends=(
        'ros2-lyrical'
        'ros2-lyrical-geographic_msgs'
        'ros2-lyrical-nav2_common'
    )
    _install_sub nav2_msgs
}

package_ros2-lyrical-nav2_navfn_planner() {
    license=('Apache-2.0' 'BSD-3-Clause')
    depends=(
        'ros2-lyrical'
        'ros2-lyrical-nav2_util'
        'ros2-lyrical-nav2_msgs'
        'ros2-lyrical-nav2_common'
        'ros2-lyrical-nav2_costmap_2d'
        'ros2-lyrical-nav2_core'
        'ros2-lyrical-nav2_ros_common'
    )
    _install_sub nav2_navfn_planner
}

package_ros2-lyrical-nav2_planner() {
    license=('Apache-2.0')
    depends=(
        'ros2-lyrical'
        'ros2-lyrical-nav2_util'
        'ros2-lyrical-nav2_msgs'
        'ros2-lyrical-nav2_common'
        'ros2-lyrical-nav2_costmap_2d'
        'ros2-lyrical-nav2_core'
        'ros2-lyrical-nav2_ros_common'
        'ros2-lyrical-backward_ros'
        'ros2-lyrical-bondcpp'
    )
    _install_sub nav2_planner
}

package_ros2-lyrical-nav2_regulated_pure_pursuit_controller() {
    license=('Apache-2.0')
    depends=(
        'ros2-lyrical'
        'ros2-lyrical-angles'
        'ros2-lyrical-nav2_common'
        'ros2-lyrical-nav2_core'
        'ros2-lyrical-nav2_util'
        'ros2-lyrical-nav2_costmap_2d'
        'ros2-lyrical-nav2_msgs'
        'ros2-lyrical-nav2_ros_common'
    )
    _install_sub nav2_regulated_pure_pursuit_controller
}

package_ros2-lyrical-nav2_rotation_shim_controller() {
    license=('Apache-2.0')
    depends=(
        'ros2-lyrical'
        'ros2-lyrical-nav2_common'
        'ros2-lyrical-nav2_core'
        'ros2-lyrical-nav2_controller'
        'ros2-lyrical-nav2_util'
        'ros2-lyrical-nav2_costmap_2d'
        'ros2-lyrical-nav2_msgs'
        'ros2-lyrical-angles'
        'ros2-lyrical-nav2_ros_common'
    )
    _install_sub nav2_rotation_shim_controller
}

package_ros2-lyrical-nav2_ros_common() {
    license=('Apache-2.0')
    depends=(
        'ros2-lyrical'
        'ros2-lyrical-nav2_common'
        'ros2-lyrical-nav2_msgs'
        'ros2-lyrical-backward_ros'
        'ros2-lyrical-bond'
        'ros2-lyrical-bondcpp'
    )
    _install_sub nav2_ros_common
}

package_ros2-lyrical-nav2_route() {
    license=('Apache-2.0')
    depends=(
        'ros2-lyrical'
        'ros2-lyrical-backward_ros'
        'ros2-lyrical-nav2_costmap_2d'
        'ros2-lyrical-nav2_msgs'
        'ros2-lyrical-nav2_util'
        'ros2-lyrical-nav2_core'
        'ros2-lyrical-angles'
        'nanoflann'
        'nlohmann-json'
        'ros2-lyrical-nav2_common'
        'ros2-lyrical-nav2_ros_common'
        'ros2-lyrical-bondcpp'
    )
    _install_sub nav2_route
}

package_ros2-lyrical-nav2_rviz_plugins() {
    license=('Apache-2.0')
    depends=(
        'ros2-lyrical'
        'ros2-lyrical-nav2_util'
        'ros2-lyrical-nav2_lifecycle_manager'
        'ros2-lyrical-nav2_msgs'
        'ros2-lyrical-nav2_route'
        'qt6-base'
        'qt6-scxml'
        'ros2-lyrical-nav2_ros_common'
        'yaml-cpp'
    )
    _install_sub nav2_rviz_plugins
}

package_ros2-lyrical-nav2_simple_commander() {
    arch=('any')
    license=('Apache-2.0')
    depends=(
        'ros2-lyrical'
        'ros2-lyrical-nav2_msgs'
    )
    _install_sub nav2_simple_commander
}

package_ros2-lyrical-nav2_smac_planner() {
    license=('Apache-2.0')
    depends=(
        'ros2-lyrical'
        'ros2-lyrical-nav2_util'
        'ros2-lyrical-nav2_msgs'
        'ros2-lyrical-nav2_common'
        'ros2-lyrical-nav2_costmap_2d'
        'ros2-lyrical-nav2_core'
        'eigen'
        'ompl'
        'nlohmann-json'
        'ros2-lyrical-angles'
        'ros2-lyrical-nav2_ros_common'
    )
    _install_sub nav2_smac_planner
}

package_ros2-lyrical-nav2_smoother() {
    license=('Apache-2.0')
    depends=(
        'ros2-lyrical'
        'ros2-lyrical-angles'
        'ros2-lyrical-nav2_util'
        'ros2-lyrical-nav2_msgs'
        'ros2-lyrical-nav_2d_utils'
        'ros2-lyrical-nav_2d_msgs'
        'ros2-lyrical-nav2_core'
        'ros2-lyrical-nav2_common'
        'ros2-lyrical-nav2_ros_common'
        'ros2-lyrical-nav2_costmap_2d'
        'ros2-lyrical-backward_ros'
        'ros2-lyrical-bondcpp'
    )
    _install_sub nav2_smoother
}

package_ros2-lyrical-nav2_system_tests() {
    license=('Apache-2.0')
    depends=(
        'ros2-lyrical'
        'ros2-lyrical-nav2_bringup'
        'ros2-lyrical-nav2_util'
        'ros2-lyrical-nav2_map_server'
        'ros2-lyrical-nav2_msgs'
        'ros2-lyrical-nav2_lifecycle_manager'
        'ros2-lyrical-nav2_navfn_planner'
        'ros2-lyrical-nav2_behavior_tree'
        'ros2-lyrical-nav2_amcl'
        'ros2-lyrical-navigation2'
        'lcov'
        'ros2-lyrical-nav2_planner'
        'ros2-lyrical-nav2_common'
    )
    _install_sub nav2_system_tests
}

package_ros2-lyrical-nav2_theta_star_planner() {
    license=('Apache-2.0')
    depends=(
        'ros2-lyrical'
        'ros2-lyrical-nav2_common'
        'ros2-lyrical-nav2_core'
        'ros2-lyrical-nav2_costmap_2d'
        'ros2-lyrical-nav2_msgs'
        'ros2-lyrical-nav2_util'
        'ros2-lyrical-nav2_ros_common'
    )
    _install_sub nav2_theta_star_planner
}

package_ros2-lyrical-nav2_util() {
    license=('Apache-2.0' 'BSD-3-Clause')
    depends=(
        'ros2-lyrical'
        'ros2-lyrical-nav2_common'
        'ros2-lyrical-bond'
        'ros2-lyrical-bondcpp'
        'ros2-lyrical-nav2_msgs'
        'ros2-lyrical-nav2_ros_common'
        'ros2-lyrical-backward_ros'
        'orocos-kdl'
    )
    _install_sub nav2_util
}

package_ros2-lyrical-nav2_velocity_smoother() {
    license=('Apache-2.0')
    depends=(
        'ros2-lyrical'
        'ros2-lyrical-nav2_util'
        'ros2-lyrical-nav2_common'
        'ros2-lyrical-nav2_ros_common'
        'ros2-lyrical-backward_ros'
        'ros2-lyrical-bondcpp'
    )
    _install_sub nav2_velocity_smoother
}

package_ros2-lyrical-nav2_voxel_grid() {
    license=('BSD-3-Clause')
    depends=(
        'ros2-lyrical'
        'ros2-lyrical-nav2_common'
    )
    _install_sub nav2_voxel_grid
}

package_ros2-lyrical-nav2_waypoint_follower() {
    license=('Apache-2.0')
    depends=(
        'ros2-lyrical'
        'ros2-lyrical-nav2_common'
        'ros2-lyrical-cv_bridge'
        'ros2-lyrical-nav2_msgs'
        'ros2-lyrical-nav2_util'
        'ros2-lyrical-nav2_core'
        'ros2-lyrical-robot_localization'
        'ros2-lyrical-geographic_msgs'
        'ros2-lyrical-nav2_ros_common'
        'ros2-lyrical-backward_ros'
        'ros2-lyrical-bondcpp'
        'opencv4'
    )
    _install_sub nav2_waypoint_follower
}

package_ros2-lyrical-nav_2d_msgs() {
    license=('BSD-3-Clause')
    depends=(
        'ros2-lyrical'
    )
    _install_sub nav_2d_msgs
}

package_ros2-lyrical-nav_2d_utils() {
    license=('BSD-3-Clause')
    depends=(
        'ros2-lyrical'
        'ros2-lyrical-nav_2d_msgs'
        'ros2-lyrical-nav2_msgs'
        'ros2-lyrical-nav2_util'
        'ros2-lyrical-nav2_common'
    )
    _install_sub nav_2d_utils
}

package_ros2-lyrical-navigation2() {
    arch=('any')
    license=('Apache-2.0')
    depends=(
        'ros2-lyrical'
        'ros2-lyrical-nav2_amcl'
        'ros2-lyrical-nav2_behavior_tree'
        'ros2-lyrical-nav2_bt_navigator'
        'ros2-lyrical-nav2_collision_monitor'
        'ros2-lyrical-nav2_constrained_smoother'
        'ros2-lyrical-nav2_controller'
        'ros2-lyrical-nav2_core'
        'ros2-lyrical-nav2_costmap_2d'
        'ros2-lyrical-nav2_dwb_controller'
        'ros2-lyrical-nav2_graceful_controller'
        'ros2-lyrical-nav2_lifecycle_manager'
        'ros2-lyrical-nav2_map_server'
        'ros2-lyrical-nav2_msgs'
        'ros2-lyrical-nav2_mppi_controller'
        'ros2-lyrical-nav2_navfn_planner'
        'ros2-lyrical-nav2_planner'
        'ros2-lyrical-nav2_behaviors'
        'ros2-lyrical-nav2_smoother'
        'ros2-lyrical-nav2_regulated_pure_pursuit_controller'
        'ros2-lyrical-nav2_route'
        'ros2-lyrical-nav2_rotation_shim_controller'
        'ros2-lyrical-nav2_rviz_plugins'
        'ros2-lyrical-nav2_simple_commander'
        'ros2-lyrical-nav2_smac_planner'
        'ros2-lyrical-nav2_theta_star_planner'
        'ros2-lyrical-nav2_util'
        'ros2-lyrical-nav2_velocity_smoother'
        'ros2-lyrical-nav2_voxel_grid'
        'ros2-lyrical-nav2_waypoint_follower'
        'ros2-lyrical-opennav_docking'
        'ros2-lyrical-opennav_docking_bt'
        'ros2-lyrical-opennav_docking_core'
        'ros2-lyrical-nav2_loopback_sim'
        'ros2-lyrical-nav2_ros_common'
        'ros2-lyrical-opennav_following'
    )
    _install_sub navigation2
}

package_ros2-lyrical-opennav_docking() {
    license=('Apache-2.0')
    depends=(
        'ros2-lyrical'
        'ros2-lyrical-angles'
        'ros2-lyrical-nav2_graceful_controller'
        'ros2-lyrical-nav2_msgs'
        'ros2-lyrical-nav2_util'
        'ros2-lyrical-opennav_docking_core'
        'ros2-lyrical-nav2_ros_common'
        'ros2-lyrical-backward_ros'
        'ros2-lyrical-bondcpp'
        'ros2-lyrical-nav2_costmap_2d'
        'orocos-kdl'
        'yaml-cpp'
    )
    _install_sub opennav_docking
}

package_ros2-lyrical-opennav_docking_bt() {
    license=('Apache-2.0')
    depends=(
        'ros2-lyrical'
        'ros2-lyrical-nav2_behavior_tree'
        'ros2-lyrical-nav2_util'
        'ros2-lyrical-nav2_core'
        'ros2-lyrical-nav2_msgs'
        'ros2-lyrical-behaviortree_cpp'
        'ros2-lyrical-nav2_ros_common'
    )
    _install_sub opennav_docking_bt
}

package_ros2-lyrical-opennav_docking_core() {
    license=('Apache-2.0')
    depends=(
        'ros2-lyrical'
        'ros2-lyrical-nav2_util'
        'ros2-lyrical-nav2_msgs'
        'ros2-lyrical-nav2_ros_common'
    )
    _install_sub opennav_docking_core
}

package_ros2-lyrical-opennav_following() {
    license=('Apache-2.0')
    depends=(
        'ros2-lyrical'
        'ros2-lyrical-nav2_msgs'
        'ros2-lyrical-nav2_util'
        'ros2-lyrical-opennav_docking'
        'ros2-lyrical-opennav_docking_core'
        'ros2-lyrical-nav2_common'
        'ros2-lyrical-angles'
        'ros2-lyrical-nav2_ros_common'
        'ros2-lyrical-bondcpp'
        'orocos-kdl'
    )
    _install_sub opennav_following
}
