#!/usr/bin/env bash
set -euo pipefail

# Uso: ./02_consulta_gnomad.sh ENTRADA.tsv SAIDA.tsv
if [[ $# -ne 2 ]]; then
  echo "Uso: $0 ENTRADA.tsv SAIDA.tsv" >&2
  exit 1
fi

entrada="$1"
saida="$2"

[[ -f "$entrada" ]] || { echo "Arquivo não encontrado: $entrada" >&2; exit 1; }

awk 'BEGIN{FS="\t"; OFS="\t"} NR==1{$(NF+1)="gnomAD_AF"} {print}' "$entrada" > "$saida"
