#!/bin/bash

BASE_DIR="/home/lorrana/Documents/Git/test-local-colab-fold/colabfold"
IMAGE_NAME="localcolabfold"

if [ -z "$1" ]; then
  echo "Uso: ./rodar_af.sh <ARQUIVO.fasta> [GPU_ID]"
  exit 1
fi

ARQUIVO_FASTA="$1"
GPU_ID="${2:-0}" 
NOME_JOB=$(basename "$ARQUIVO_FASTA" .fasta)

echo ">>> Preparando diretórios..."
mkdir -p "$BASE_DIR/input"
mkdir -p "$BASE_DIR/output/$NOME_JOB"
mkdir -p "$BASE_DIR/cache"

echo ">>> Rodando $ARQUIVO_FASTA na GPU $GPU_ID..."

docker run --rm \
    --gpus "\"device=$GPU_ID\"" \
    -v "$BASE_DIR/input:/input:rw" \
    -v "$BASE_DIR/output:/output:rw" \
    -v "$BASE_DIR/cache:/cache:rw" \
    -e TF_FORCE_UNIFIED_MEMORY=1 \
    -e XLA_PYTHON_CLIENT_MEM_FRACTION=4.0 \
    --user $(id -u):$(id -g) \
    $IMAGE_NAME \
    "/input/$ARQUIVO_FASTA" "/output/$NOME_JOB" \
    --amber \
    --use-gpu-relax \
    --model-type alphafold2_multimer_v3

# docker run --rm \
#     -v "$BASE_DIR/input:/input:rw" \
#     -v "$BASE_DIR/output:/output:rw" \
#     -v "$BASE_DIR/cache:/cache:rw" \
#     --user $(id -u):$(id -g) \
#     $IMAGE_NAME \
#     "/input/$ARQUIVO_FASTA" "/output/$NOME_JOB" \
#     --amber \
#     --cpu \
#     --model-type alphafold2_multimer_v3