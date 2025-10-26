module load jobutils/1.0 ninja/1.11.1 cuda/12.6.0 # however, need lower for nicer vendor profilers ....
module load python/3.9.12 cmake/3.30.5
source myenv/bin/activate

export USE_CUDA=1
export USE_DISTRIBUTED=1

export PYTORCH_ROCM_ARCH="gfx942"   # MI300A
export USE_KINETO=1
export USE_XPU=0
export GLIBCXX_USE_CXX11_ABI=0
export CMAKE_GENERATOR="Ninja"
export MAX_JOBS=4 # IMPORTANT
export TORCH_CUDA_ARCH_LIST="9.0+PTX"
export CMAKE_CUDA_ARCHITECTURES=90


# let's make our builds faster
export USE_FLASH_ATTENTION=0
export BUILD_TEST=0
export USE_MKLDNN=0
export USE_XNNPACK=0
export CMAKE_CUDA_COMPILER_LAUNCHER=ccache
export CMAKE_C_COMPILER_LAUNCHER=ccache
export CMAKE_CXX_COMPILER_LAUNCHER=ccache
