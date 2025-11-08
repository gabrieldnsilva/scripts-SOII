#!/bin/bash

# -- Entrada do Usuário --
read -p "Digite o caminho do arquivo com a lista de IPs: " ARQUIVO_IPS
read -p "Digite o nome do arquivo de log para salvar os resultados: " ARQUIVO_LOG

# --- Validação do Arquivo de Entrada ---
if [ ! -f "$ARQUIVO_IPS" ] || [ ! -r "$ARQUIVO_IPS" ]; then
    echo "Erro: O arquivo de IPs '$ARQUIVO_IPS' não existe ou não pode ser lido."
    echo "Script finalizado."
    exit 1
fi

# --- Execução Principal ---
echo "Iniciando verificação de ping em: $(date)" > "$ARQUIVO_LOG"
echo "Lendo IPs do arquivo: $ARQUIVO_IPS" >> "$ARQUIVO_LOG"
echo "-------------------------------" >> "$ARQUIVO_LOG"

echo "Verificando IPs... (isso pode levar algum tempo)"


# Usamos while read para processar cada linha do arquivo de IPs
while read -r ip || [ -n "$ip" ] #-- lê até a última linha mesmo que não termine com [ENTER];
do
    if [ -n "$ip" ]; then
        # -c 4: envia 4 pacotes, -W 2: espera 2 segundos por resposta
        ping -c 4 -W 2 "$ip" > /dev/null 2>&1

        if [ $? -eq 0 ]; then
            echo "[ONLINE] $ip" | tee -a "$ARQUIVO_LOG"
        else 
            echo "[OFFLINE] $ip" | tee -a "$ARQUIVO_LOG"
        fi
    fi
done < "$ARQUIVO_IPS"

echo "-------------------------------" >> "$ARQUIVO_LOG"
echo "Verificação concluída em: $(date)" >> "$ARQUIVO_LOG"

