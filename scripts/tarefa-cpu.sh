#!/usr/bin/env bash
# Tarefa de CPU do projeto: encode/QA/chunks dos videos.
# Uso: tarefa-cpu.sh <teste|encode|qa> [arquivo]
set -euo pipefail
mkdir -p resultado
case "${1:-teste}" in
  teste)
    { echo "CPU externa OK"; nproc; free -h; uname -a; date -u; } | tee resultado/teste.txt
    ffmpeg -version | head -1 >> resultado/teste.txt || true
    # encode de prova: 5s 1080x1920 gerado por codigo
    ffmpeg -y -f lavfi -i testsrc2=size=1080x1920:rate=30:duration=5 \
      -c:v libx264 -preset medium -crf 20 resultado/prova-encode.mp4 2>/dev/null
    ls -lh resultado/ ;;
  encode|qa)
    echo "Tarefa $1: colocar o arquivo do projeto no repo e adaptar este script." ;;
  *) echo "tarefa desconhecida: $1"; exit 1 ;;
esac
