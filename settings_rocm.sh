export MAMBA_EXE='/g/g90/handrick1/.local/bin/micromamba';
export MAMBA_ROOT_PREFIX='/g/g90/handrick1/micromamba';
__mamba_setup="$("$MAMBA_EXE" shell hook --shell bash --root-prefix "$MAMBA_ROOT_PREFIX" 2> /dev/null)"
if [ $? -eq 0 ]; then
    eval "$__mamba_setup"
else
    alias micromamba="$MAMBA_EXE"
fi
unset __mamba_setup
eval "$(micromamba shell hook --shell bash)"
micromamba activate torch-dev
module load rocm/6.4.1
module load amd/6.4.1

module load cmake/3.29.2
module load ninja

export HIP_PATH=$(dirname $(dirname $(which hipcc)))
export PATH=$ROCM_HOME/bin:$HIP_PATH/bin:$PATH
export LD_LIBRARY_PATH=$ROCM_HOME/lib:$ROCM_HOME/lib64:$HIP_PATH/lib:$LD_LIBRARY_PATH

export USE_CUDA=0
export USE_ROCM=1
export USE_DISTRIBUTED=1

export PYTORCH_ROCM_ARCH="gfx942"   # MI300A
export CC=/usr/tce/packages/gcc/gcc-13.3.1/bin/gcc
export CXX=/usr/tce/packages/gcc/gcc-13.3.1/bin/g++
export USE_KINETO=1 # assuming we add the Tal diff
export USE_XPU=0
export GLIBCXX_USE_CXX11_ABI=0
export CMAKE_GENERATOR="Ninja"
export MAX_JOBS=4 # IMPORTANT

pip install --upgrade typing_extensions
make triton
python tools/amd_build/build_amd.py

# GOOD manual from ORNL Frontier:
# https://docs.olcf.ornl.gov/software/analytics/pytorch_frontier.html#ex-code
#
# NUKING:
# python setup.py clean
# rm -rf build/ dist/ torch.egg-info
# ccache -C
