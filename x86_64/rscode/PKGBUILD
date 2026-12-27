# Maintainer: Nguyen Ky <nhktmdzhg at google mail>
pkgname=rscode
pkgver=1.151.0.5
pkgrel=2
pkgdesc="Visual Studio Code rebuilt in Rust (native GPUI port)"
arch=('x86_64' 'aarch64')
url="https://github.com/rokartur/rscode"
license=('Apache-2.0')
depends=(
    'alsa-lib'
    'bash'
    'bun'
    'cairo'
    'ca-certificates'
    'curl'
    'dbus'
    'fontconfig'
    'freetype2'
    'gdk-pixbuf2'
    'glib2'
    'glib-networking'
    'glibc'
    'gtk3'
    'hicolor-icon-theme'
    'krb5'
    'libgcc'
    'libsecret'
    'libstdc++'
    'libx11'
    'libxcb'
    'libxkbcommon'
    'libxkbcommon-x11'
    'libxkbfile'
    'openssl'
    'sqlite'
    'vulkan-icd-loader'
    'wayland'
    'webkit2gtk-4.1'
    'xdg-utils'
    'zstd'
)
makedepends=(
    'clang'
    'cmake'
    'git'
    'jq'
    'nodejs'
    'pnpm'
    'python'
    'rustup'
    'unzip'
    'zig'
)

options=('!strip' '!debug' '!lto')

_vscodever="${pkgver%.*}"
case "$CARCH" in
    x86_64) _arch=x64 ;;
    aarch64) _arch=arm64 ;;
esac

source=(
    "${pkgname}::git+https://github.com/rokartur/rscode.git#tag=v${pkgver}"
    "upstream::git+https://github.com/microsoft/vscode.git#tag=${_vscodever}"
)
sha256sums=('SKIP' 'SKIP')

build() {
    cd "${srcdir}/${pkgname}"

    export VSCODE_SRC="${srcdir}/upstream"
    export ZIG_GLOBAL_CACHE_DIR="${srcdir}/zig-cache"

    port/tools/build/fetch-ghostty-zig-packages

    (
        cd "${VSCODE_SRC}"
        VSCODE_SKIP_NODE_VERSION_CHECK=1 pnpm install
        pnpm run compile
    )

    bun port/tools/build/build-exthost

    rustup install stable
    rustup default stable
    export RUSTUP_TOOLCHAIN=stable

    (
        cd native
        CARGO_PROFILE_RELEASE_DEBUG=false \
        CARGO_PROFILE_RELEASE_LTO=thin \
        CARGO_PROFILE_RELEASE_CODEGEN_UNITS=16 \
        cargo build --release -p app --locked
    )

    local _script="${srcdir}/${pkgname}/.package-arch.ts"
    cat > "${_script}" <<'EOF'
import { cpSync, mkdirSync, readFileSync, rmSync, writeFileSync } from 'node:fs';
import { join } from 'node:path';
import { buildProduct, copyAppFiles } from './port/tools/package/app-files.ts';
import { vscodeSrc } from './port/tools/lib/vscode-src.ts';

const platform = 'linux';
const arch = process.arch === 'arm64' ? 'arm64' : 'x64';
const root = process.cwd();
const out = join(root, 'native/target', `RSCode-${platform}-${arch}`);
const { updateUrl: _updateUrl, ...product } = await buildProduct();
const name = product.applicationName;

rmSync(out, { recursive: true, force: true });
const app = join(out, 'resources/app');
mkdirSync(app, { recursive: true });
cpSync(join(root, 'native/target/release/rscode'), join(out, name));
await Bun.$`strip --strip-debug ${join(out, name)}`;

const shellCommand = readFileSync(join(vscodeSrc, 'resources/linux/bin/code.sh'), 'utf8')
    .replaceAll('@@APPNAME@@', name)
    .replaceAll('@@PRODNAME@@', product.nameLong);
mkdirSync(join(out, 'bin'));
writeFileSync(join(out, 'bin', name), shellCommand, { mode: 0o755 });

const desktop = readFileSync(join(vscodeSrc, 'resources/linux/code.desktop'), 'utf8')
    .replaceAll('@@NAME_LONG@@', product.nameLong)
    .replaceAll('@@DESKTOP_NAME@@', product.linuxDesktopName)
    .replaceAll('@@NAME@@', name)
    .replaceAll('@@EXEC@@', name)
    .replaceAll('@@ICON@@', product.linuxIconName);
writeFileSync(join(out, `${product.linuxDesktopName}.desktop`), desktop);
cpSync(join(root, 'port/AppIcon.png'), join(out, `${product.linuxIconName}.png`));

writeFileSync(join(app, 'product.json'), JSON.stringify(product, null, '\t'));
await copyAppFiles(app, join(vscodeSrc, 'extensions'), platform, arch);
EOF
    bun "${_script}"
    rm -f "${_script}"
}

package() {
    cd "${srcdir}/${pkgname}"

    local _out="${srcdir}/${pkgname}/native/target/RSCode-linux-${_arch}"

    install -d "${pkgdir}/usr/lib"
    cp -a "${_out}" "${pkgdir}/usr/lib/rscode"

    install -d "${pkgdir}/usr/bin"
    ln -s /usr/lib/rscode/bin/rscode "${pkgdir}/usr/bin/rscode"

    install -Dm644 "${_out}/com.rokartur.rscode.desktop" "${pkgdir}/usr/share/applications/com.rokartur.rscode.desktop"
    install -Dm644 "${_out}/rscode.png" "${pkgdir}/usr/share/icons/hicolor/512x512/apps/rs"
    rm -rf "${pkgdir}/usr/lib/rscode/resources/app/node_modules/.pnpm/he@1.2.0/node_modules/he/man"
    rm -rf "${pkgdir}/usr/lib/rscode/resources/app/node_modules/.pnpm/katex@0.16.47/node_modules/katex/src"
    rm -rf "${pkgdir}/usr/lib/rscode/resources/app/node_modules/.pnpm/@vscode+spdlog@0.15.8/node_modules/@vscode/spdlog/deps/spdlog/scripts"

    find "${pkgdir}/usr/lib/rscode" -type d -empty -delete

    install -Dm644 LICENSE.txt "${pkgdir}/usr/share/licenses/${pkgname}/LICENSE.txt"
    install -Dm644 NOTICE.txt "${pkgdir}/usr/share/licenses/${pkgname}/NOTICE.txt"
}
