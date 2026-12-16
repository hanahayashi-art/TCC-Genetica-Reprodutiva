#!/usr/bin/env bash
set -euo pipefail

# Uso: ./01_cruzamento_clinvar_dnabrasil.sh ENTRADA.tsv SAIDA.tsv
if [[ $# -ne 2 ]]; then
  echo "Uso: $0 ENTRADA.tsv SAIDA.tsv" >&2
  exit 1
fi

entrada="$1"
saida="$2"

[[ -f "$entrada" ]] || { echo "Arquivo não encontrado: $entrada" >&2; exit 1; }

printf 'chr\tpos\tref\talt\tclinvar\tdnabrasil\n' > "$saida"
echo "Criação do arquivo $saida concluída. Adicionar a consulta e o cruzamento real." >&2
