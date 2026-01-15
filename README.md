# LocalColabFold

Este repositório serve para validar a configuração do [LocalColabFold](https://github.com/YoshitakaMo/localcolabfold).

# Como executar

0. Configurar o Docker (`docs/config.md`)

1. Fazer o build da imagem

```bash
cd src
bash build.sh
```

2. Mudar o BASE_DIR para o diretorio do seu usuário no script `src/run.sh`

2. Executar o script

```bash
cd src
bash src/run.sh
```