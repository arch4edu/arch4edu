# Maintainer: Mohamed Amine Zghal (medaminezghal) <medaminezghal at outlook dot com>

_name=kernels
pkgname=python-$_name
pkgver=0.19.3
pkgrel=1
pkgdesc="Download compute kernels from the Hugging Face Hub."
arch=('x86_64' 'aarch64')
_repo='https://github.com/huggingface/kernels'
url="$_repo/tree/main/$_name"
license=('Apache-2.0')
depends=('python'
         'python-huggingface-hub'
         'python-packaging'
         'python-yaml'
         'python-tomlkit'
         'glibc'
         'libgcc')
makedepends=('python-maturin'
             'python-build'
             'python-installer')
checkdepends=('python-mktestdocs'
              'python-pytest'
              'python-pytest-benchmark'
              'python-pytorch'
              'python-apache-tvm-ffi'
              'python-matplotlib'
              'python-numpy'
              'python-tabulate')
optdepends=('python-matplotlib: benchmark'
            'python-numpy: benchmark'
            'python-tabulate: benchmark'
            'python-pytorch: benchmark'

            'python-sigstore: sigstore'

            'python-pytorch: torch'

            'python-nvidia-cutlass-dsl: curated'
            'python-einops: curated'
            'python-apache-tvm-ffi: curated'

            'python-einops: curated-xpu'
            'python-apache-tvm-ffi: curated-xpu'

            'cuda: CUDA detection without PyTorch')
source=("$_name-$pkgver.tar.gz::$_repo/archive/refs/tags/v$pkgver.tar.gz")
sha256sums=('e5571de52714b0257040f3708d1a26a9889166e28fd93a2fba19e327727c3fb3')

prepare() {
  cd "$_name-$pkgver/$_name"
  # Use the maturin version shipped by Arch
  sed -i '/^requires = /s/"maturin[<>=!~][^"]*"/"maturin"/' pyproject.toml
  # Use httpx2 shipped with huggingface-hub 2 instead of httpx
  sed -i 's/^import httpx$/import httpx2 as httpx/' tests/test_cli_describe_api.py tests/test_trust_remote_code.py
}

build() {
  cd "$_name-$pkgver/$_name"
  python -m build --wheel --no-isolation
}

check() {
  local pytest_options=(
    -vv
    --disable-warnings
    --ignore=tests/test_validate.py
    --deselect tests/test_basic.py::test_trust_remote_code_flag_allows_untrusted
    --deselect tests/test_basic.py::test_trust_remote_code_allowlist_allows_untrusted
    --deselect tests/test_layer.py::test_missing_kernel_build_falls_back
  )
  cd "$_name-$pkgver/$_name"
  export HF_HUB_DOWNLOAD_TIMEOUT=60
  python -m venv --system-site-packages test-env
  test-env/bin/python -m installer dist/*.whl
  PATH="$PWD/test-env/bin:$PATH" test-env/bin/python -P -m pytest "${pytest_options[@]}" tests
}

package() {
  cd "$_name-$pkgver/$_name"
  python -m installer --destdir="$pkgdir" dist/*.whl
}
