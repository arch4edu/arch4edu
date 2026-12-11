startup --output_user_root=${srcdir}/base

build --repository_cache=${srcdir}/repo
build --disk_cache=${srcdir}/cache
build --sandbox_base=${srcdir}/sandbox

build --repo_env=HERMETIC_PYTHON_VERSION=3.14
build --repo_env=ML_WHEEL_TYPE=release
build --repo_env=LOCAL_CUDA_PATH="${srcdir}/local-cuda"
build --repo_env=LOCAL_CUDNN_PATH="${srcdir}/local-cudnn"
build --repo_env=LOCAL_NCCL_PATH="${srcdir}/local-nccl"
# nvcc defines __clang__ when clang is the host compiler; C++20 abseil then
# uses the _Nullable class annotation, which nvcc's frontend cannot parse.
build --cxxopt=-D_Nullable=
build --cxxopt=-D_Nonnull=
# The cuda_config crosstool links with clang-20, which adds neither libstdc++
# nor libm; flatbuffers' flatc needs libm at link time.
build --linkopt=-lm
build --host_linkopt=-lm

build --repo_env=BAZEL_COMPILER="/usr/lib/llvm20/bin/clang-20"
build --repo_env=CC="/usr/lib/llvm20/bin/clang-20"
build --repo_env=CXX="/usr/lib/llvm20/bin/clang++"

build --action_env=CLANG_COMPILER_PATH="/usr/lib/llvm20/bin/clang-20"
build --action_env=CLANG_CUDA_COMPILER_PATH="/usr/lib/llvm20/bin/clang-20"
build --action_env=CUDAHOSTCXX="/usr/lib/llvm20/bin/clang++"

build --config=avx_posix
build --config=build_cuda_with_nvcc
# The local CUDA toolchain reads this flag while configuring the repository.
build --repo_env=TF_NVCC_CLANG=1
build --config=clang
build --config=cuda13
build --repo_env=HERMETIC_CUDA_COMPUTE_CAPABILITIES="sm_75,sm_80,sm_86,sm_87,sm_90,sm_100,sm_103,sm_110,compute_120"
build --config=cuda_clang_local
# Keep libgcc_s frame registration when JAX expands its Linux config.
build:linux --@llvm-project//llvm:use_libunwind_for_eh_frame_registration=False
build --config=cuda_libraries_from_stubs
build --config=mkl_open_source_only
build --define=xnn_enable_avxvnniint8=false

build --jobs=4
build --local_resources=cpu=4
build --verbose_failures=true
build --disk_cache=/cache/bazel
build --repository_cache=/cache/bazel-repo
