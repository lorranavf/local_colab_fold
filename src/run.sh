#!/bin/bash

BASE_DIR="/home/lorrana/projects/local_colab_fold/data"
IMAGE_NAME="localcolabfold/localcolabfold:latest"


ARQUIVO_FASTA="$BASE_DIR/samples/multimer.fasta"
GPU_ID="0" 
NOME_JOB=$(basename "$ARQUIVO_FASTA" .fasta)

echo ">>> Preparando diretórios..."
mkdir -p "$BASE_DIR/$NOME_JOB/input"
mkdir -p "$BASE_DIR/$NOME_JOB/output"
mkdir -p "$BASE_DIR/$NOME_JOB/cache"

cp "$ARQUIVO_FASTA" "$BASE_DIR/$NOME_JOB/input"

echo ">>> Rodando $ARQUIVO_FASTA na GPU $GPU_ID..."

docker run --rm \
    --gpus "\"device=$GPU_ID\"" \
    -v "$BASE_DIR/$NOME_JOB/input:/input:rw" \
    -v "$BASE_DIR/$NOME_JOB/output:/output:rw" \
    -v "$BASE_DIR/$NOME_JOB/cache:/cache:rw" \
    -e TF_FORCE_UNIFIED_MEMORY=1 \
    -e XLA_PYTHON_CLIENT_MEM_FRACTION=0.85 \
    --user $(id -u):$(id -g) \
    $IMAGE_NAME \
    "/input/$NOME_JOB.fasta" "/output" \
    --amber \
    --use-gpu-relax \
    --model-type alphafold2_multimer_v3 \
    2>&1 | tee "$BASE_DIR/$NOME_JOB/output/docker_run.log"


# docker run --rm \
#     -v "$BASE_DIR/input:/input:rw" \
#     -v "$BASE_DIR/output:/output:rw" \
#     -v "$BASE_DIR/cache:/cache:rw" \
#     --user $(id -u):$(id -g) \
#     $IMAGE_NAME \
#     "/input/$NOME_JOB.fasta" "/output" \
#     --amber \
#     --cpu \
#     --model-type alphafold2_multimer_v3