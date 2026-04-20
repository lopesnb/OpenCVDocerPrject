# 1. 土台 (最新のUbuntu)
FROM ubuntu:24.04

# 2. タイムゾーンなどの対話入力を無効化（自動ビルドのため）
ENV DEBIAN_FRONTEND=noninteractive

# 3. 開発ツールとライブラリを一気に入れる
RUN apt-get update && apt-get install -y \
    build-essential \
    cmake \
    git \
    libopencv-dev \
    libboost-all-dev \
    libasio-dev \
    gdb \
    && apt-get clean

# 4. コンテナ内の作業ディレクトリ
WORKDIR /work