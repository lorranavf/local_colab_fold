
FROM nvidia/cuda:12.4.0-devel-ubuntu22.04

ENV DEBIAN_FRONTEND=noninteractive

RUN apt-get update && apt-get install -y \
    curl \
    git \
    wget \
    gcc-12 \
    g++-12 \
    tar \
    unzip \
    && rm -rf /var/lib/apt/lists/*

RUN update-alternatives --install /usr/bin/gcc gcc /usr/bin/gcc-12 100 \
    && update-alternatives --install /usr/bin/g++ g++ /usr/bin/g++-12 100

WORKDIR /app

RUN wget https://raw.githubusercontent.com/YoshitakaMo/localcolabfold/refs/heads/main/v1.5.5_old_installers/install_colabbatch_linux.sh \
    && chmod +x install_colabbatch_linux.sh \
    && bash install_colabbatch_linux.sh

ENV PATH="/app/localcolabfold/colabfold-conda/bin:${PATH}"
ENV LD_LIBRARY_PATH="/app/localcolabfold/colabfold-conda/lib:${LD_LIBRARY_PATH}"

ENV MPLCONFIGDIR=/cache
ENV XDG_CACHE_HOME=/cache

RUN mkdir -p /cache && chmod 777 /cache

ENTRYPOINT ["colabfold_batch"]

CMD ["--help"]