#!/bin/bash

# --- Configuração ---
LOG_FILE="file_classification.log"

# --- Entrada do Usuário ---
read -p "Por favor, digite o caminho do diretório que deseja analisar: " DIR_PATH

# --- Validação do Diretório --- 
if [ ! -d $DIR_PATH ]; then
    echo "Erro: O diretório '$DIR_PATH' não foi encontrado."
    echo "Script Finalizado."
    exit 1
fi

# --- Execução Principal ---
echo "Iniciando a classificação no diretório: $DIR_PATH" > "$LOG_FILE"
echo "Log gerado em: $(date)" >> "$LOG_FILE"
echo "----------------------------------------" >> "$LOG_FILE"

# Função para classificar arquivos e diretórios
for item_path in "$DIR_PATH"/*
do

    # Necessário verificar se o item existe (caso o diretório esteja vazio).
    if [ ! -e "$item_path" ]; then
        echo "Aviso: Diretório '$DIR_PATH' está vazio." >> "$LOG_FILE"
        break
    fi
    
    # Extrai apenas o nome do arquivo do path (ex: "documento.txt")
    nome_item=$(basename "$item_path")

    # Verifica se o item é um DIRETÓRIO
    if [ -d "$item_path" ]; then
        echo "[DIRETÓRIO] $nome_item" >> "$LOG_FILE"
    
    # Verifica se é um ARQUIVO regular
    elif [ -f "$item_path" ]; then
        tamanho=$(du -b "$item_path" | cut -f1)
        echo "[ARQUIVO] $nome_item (Tamanho: $tamanho bytes)" >> "$LOG_FILE"

    else
        echo "[OUTRO] $nome_item" >> "$LOG_FILE"
    fi
done

echo "-----------------------------------------" >> "$LOG_FILE"
echo "Classificação concluída. Verifique o arquivo de log: $LOG_FILE"