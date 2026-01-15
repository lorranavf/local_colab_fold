# Configurar acesso do Docker à GPU: Ubuntu 22.04

```bash
sudo apt install -y nvidia-container-toolkit && \
sudo apt install -y nvidia-cuda-toolkit && \
sudo nvidia-ctk runtime configure --runtime=docker && \
sudo systemctl restart docker
```

# Configurar acesso do Docker à GPU: Ubuntu 24.04
```bash
# 1. Adicionar a chave GPG oficial da NVIDIA
echo "[1/5] Adicionando chave GPG..."
curl -fsSL https://nvidia.github.io/libnvidia-container/gpgkey | sudo gpg --dearmor -o /usr/share/keyrings/nvidia-container-toolkit-keyring.gpg

# 2. Configurar o repositório oficial
echo "[2/5] Configurando repositório..."
curl -s -L https://nvidia.github.io/libnvidia-container/stable/deb/nvidia-container-toolkit.list | \
  sed 's#deb https://#deb [signed-by=/usr/share/keyrings/nvidia-container-toolkit-keyring.gpg] https://#g' | \
  sudo tee /etc/apt/sources.list.d/nvidia-container-toolkit.list

# 3. Atualizar índices e instalar o toolkit
echo "[3/5] Instalando nvidia-container-toolkit..."
sudo apt-get update
sudo apt-get install -y nvidia-container-toolkit

# 4. Configurar o Docker para usar o runtime da NVIDIA
echo "[4/5] Configurando runtime do Docker..."
sudo nvidia-ctk runtime configure --runtime=docker

# 5. Reiniciar o serviço do Docker
echo "[5/5] Reiniciando o Docker..."
sudo systemctl restart docker

echo "--- Instalação concluída com sucesso! ---"
echo "Para testar, execute: sudo docker run --rm --runtime=nvidia --gpus all nvidia/cuda:12.0-base-ubuntu22.04 nvidia-smi"
```