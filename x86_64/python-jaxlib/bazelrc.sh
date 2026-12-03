build --repo_env=HERMETIC_PYTHON_VERSION=3.14
build --repo_env=ML_WHEEL_TYPE=release

build --repo_env=BAZEL_COMPILER="/usr/lib/llvm20/bin/clang-20"
build --repo_env=CC="/usr/lib/llvm20/bin/clang-20"
build --repo_env=CXX="/usr/lib/llvm20/bin/clang++"

build --action_env=CLANG_COMPILER_PATH="/usr/lib/llvm20/bin/clang-20"

build --config=avx_posix
build --config=clang
build --config=clang_local
# Keep libgcc_s frame registration when JAX expands its Linux config.
build:linux --@llvm-project//llvm:use_libunwind_for_eh_frame_registration=False
build --config=mkl_open_source_only
build --define=xnn_enable_avxvnniint8=false

build --jobs=12
build --local_resources=cpu=12
build --verbose_failures=true
