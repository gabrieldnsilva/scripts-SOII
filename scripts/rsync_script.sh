#/bin/bash

# --- Configuração e Dependências ---
# Verifica se o rsync está instalado (programação defensiva)
if ! command -v rsync &> /dev/null; 
then
  # No caso de falha: (GERADO POR IA)
    echo "--------------------------------------------------------"
    echo "⚠️  ERRO: Dependência não encontrada!"
    echo "O comando 'rsync' não está instalado no seu sistema."
    echo "Este script precisa do 'rsync' para sincronizar os arquivos."
    echo
    echo "➡️  Para instalar, use o gestor de pacotes da sua distribuição:"
    echo "  - Arch/Manjaro (yay): yay -S rsync"
    echo "  - Arch (pacman):      sudo pacman -S rsync"
    echo "  - Debian/Ubuntu:      sudo apt install rsync"
    echo "  - Fedora:             sudo dnf install rsync"
    echo
    echo "Por favor, instale o 'rsync' e execute o script novamente."
    echo "--------------------------------------------------------"
    exit 1 # Encerra o script com erro
fi

# --- Entrada do Usuário ---
read -p "Digite o caminho do diretório de ORIGEM: " ORIGEM
read -p "Digite o caminho do diretório de DESTINO: " DESTINO

# --- Validação dos Diretórios ---
if [ ! -d "$ORIGEM" ]; then
    echo "Erro: O diretório de ORIGEM '$ORIGEM' não existe."
    echo "Sincronização cancelada."
    exit 1
fi

# --- No caso de DESTINO não existir, dá a opção de criar ---
if [ ! -d "$DESTINO" ]; then
    read -p "O diretório de DESTINO '$DESTINO' não existe. Deseja criá-lo? (s/n): " RESP

    if [[ "$RESP" == "s" || "$RESP" == "S" ]]; then
        # Se o usuário disse SIM, tenta criar
        mkdir -p "$DESTINO"

        if [ $? -eq 0 ]; then
            echo "Sucesso. Diretório de DESTINO '$DESTINO' criado."
        else
            echo "Erro: Não foi possível criar o diretório de DESTINO '$DESTINO'."
            echo "Sincronização cancelada."
            exit 1
        fi
    
    else
        # Caso != s ou S, informa e encerra o script.
        echo "O usuário optou por não criar o diretório."
        echo "Sincronização cancelada."
        exit 1
    fi
fi

# --- Execução Principal: rsync --- 
echo "Iniciando a sincronização de '$ORIGEM' para '$DESTINO'..."

rsync -av --delete "$ORIGEM"/ "$DESTINO"/

if [ $? -eq 0 ]; then
    echo "Sincronização concluída com sucesso."
else
    echo "Erro durante a sincronização."
fi