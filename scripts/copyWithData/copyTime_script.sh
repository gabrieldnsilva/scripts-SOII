#!/bin/bash

# LEMBRANDO QUE PARA EXECUTAR, É NECESSÁRIO PASSAR O CAMINHO DO ARQUIVO COMO PARÂMETRO
# Exemplo: ./copyTime_script.sh /caminho/do/arquivo.txt

# --- Configuração ---
SOURCE_DIR="."
LOG_FILE="copyTime.log"

# --- Validações ---
# Verifica se o parâmetro foi passado
if  [ -z "$1" ]; then
    echo "Erro: Nenhum arquivo foi especificado."
    echo "Uso correto: $0 <caminho_do_arquivo>"
    exit 1
fi

# Armazena o parâmetro com nome
ARQUIVO_ORIGEM="$1"

# Verifica se o arquivo de origem existe
if [ ! -f "$ARQUIVO_ORIGEM" ]; then
    echo "Erro: O arquivo '$ARQUIVO_ORIGEM' não existe ou não é um arquivo."
    exit 1
fi

# --- Execução Principal ---

# Define o TIMESTAMP no formato esperado
TIMESTAMP=$(date +'%d-%m-%y-%H:%M')

# Define o nome do arquivo base
NOME_BASE=$(basename "$ARQUIVO_ORIGEM")

# Define o caminho completo do arquivo de destino
ARQUIVO_DESTINO="${SOURCE_DIR}/${NOME_BASE}-${TIMESTAMP}"

# Realiza a cópia
echo "Copiando '$ARQUIVO_ORIGEM' para '$ARQUIVO_DESTINO'..."
cp "$ARQUIVO_ORIGEM" "$ARQUIVO_DESTINO"

# Verifica se a cópia foi bem-sucedida
if [ $? -eq 0 ]; then
    LOG_MSG="Copia do arquivo $(readlink -f "$ARQUIVO_ORIGEM") para $(readlink -f "$ARQUIVO_DESTINO")"

    echo "Sucesso."

    # Data atual + Mensagem de log
    echo "$(date): $LOG_MSG" >> "$LOG_FILE"
else 
    echo "Erro: Falha ao copiar o arquivo."
    exit 1
fi