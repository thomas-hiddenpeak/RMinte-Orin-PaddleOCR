#!/bin/bash
# Build script for PaddleOCR C++ inference on Jetson AGX Orin (SM87)

set -e

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
BUILD_DIR="${SCRIPT_DIR}/build_sm87"

# Paddle Inference library path
PADDLE_LIB="/home/rm01/hzProject/Paddle/build_sm87/paddle_inference_install_dir"

# OpenCV path (system installed)
OPENCV_DIR="/usr"

# CUDA paths
CUDA_HOME="/usr/local/cuda-12.6"
CUDA_LIB="${CUDA_HOME}/lib64"
CUDNN_LIB="/usr/lib/aarch64-linux-gnu"

echo "=== Building PaddleOCR C++ Inference for Jetson AGX Orin (SM87) ==="
echo "PADDLE_LIB: ${PADDLE_LIB}"
echo "OPENCV_DIR: ${OPENCV_DIR}"
echo "CUDA_LIB: ${CUDA_LIB}"
echo "CUDNN_LIB: ${CUDNN_LIB}"

# Create build directory
mkdir -p "${BUILD_DIR}"
cd "${BUILD_DIR}"

# Configure with CMake
cmake .. \
    -DPADDLE_LIB="${PADDLE_LIB}" \
    -DWITH_GPU=ON \
    -DWITH_MKL=OFF \
    -DWITH_STATIC_LIB=OFF \
    -DCUDA_LIB="${CUDA_LIB}" \
    -DCUDNN_LIB="${CUDNN_LIB}" \
    -DOPENCV_DIR="${OPENCV_DIR}" \
    -DCMAKE_BUILD_TYPE=Release

# Build
make -j$(nproc)

echo "=== Build complete! ==="
echo "Binary location: ${BUILD_DIR}/ppocr"
