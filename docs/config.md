# Configurar acesso do Docker à GPU

```bash
sudo apt install -y nvidia-container-toolkit
sudo apt install -y nvidia-cuda-toolkit
sudo nvidia-ctk runtime configure --runtime=docker
sudo systemctl restart docker
```