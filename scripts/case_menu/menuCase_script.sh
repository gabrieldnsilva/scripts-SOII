#!/bin/bash

# --- Verificação de Dependência (tar) ---
if ! command -v tar &> /dev/null
then
    echo "--------------------------------------------------------"
    echo "⚠️  ERRO: Dependência não encontrada!"
    echo "O comando 'tar' não está instalado no seu sistema."
    echo "Este script depende dele para funcionar."
    echo "Por favor, instale o 'tar' e execute o script novamente."
    echo "--------------------------------------------------------"

    if [[ "$OSTYPE" == "linux-gnu"* ]]; then
        echo "Para instalar o 'tar', você pode usar o seguinte comando:"
        echo "  pacman -S tar            # Para distribuições baseadas em Arch Linux"
        echo "  sudo apt-get install tar    # Para distribuições baseadas em Debian/Ubuntu"
        echo "  sudo yum install tar        # Para distribuições baseadas em Red Hat/CentOS"
    elif [[ "$OSTYPE" == "darwin"* ]]; then
        echo "Para instalar o 'tar', você pode usar o Homebrew com o seguinte comando:"
        echo "  brew install gnu-tar"
    else
        echo "Consulte a documentação do seu sistema operacional para instruções de instalação do 'tar'."
    fi

    exit 1
fi

# --- Função Principal do Menu --- 
menu_principal() {
    clear

    # Exibe menu (GERADO POR IA)
    echo "==========================================="
    echo "  Menu de Utilitários de Compactação (TAR)   "
    echo "==========================================="
    echo "1. Compactar arquivos (tar.gz)"
    echo "2. Descompactar TUDO (para /home/restore)"
    echo "3. Descompactar um ÚNICO arquivo"
    echo "4. Listar arquivos de um backup (tar.gz)"
    echo "5. Sair"
    echo "--------------------------------------"
    read -p "Escolha uma opção (1-5): " OPCAO

    case $OPCAO in

    # --- Opção 1: Compactar arquivos ---
    1)
        echo "--- 1. Compactar Arquivos ---"
        read -p "Quais arquivos/pastas deseja compactar (ex: arq1 arq2 pasta1): " ARQUIVOS_PARA_COMPACTAR
        read -p "Qual o nome do arquivo final (ex: backup.tar.gz): " ARQUIVO_FINAL
            
        # Comando baseado no exemplo: tar -zcvf 
        tar -zcvf "$ARQUIVO_FINAL" $ARQUIVOS_PARA_COMPACTAR
            
        echo "Sucesso! Arquivo '$ARQUIVO_FINAL' criado."
        ;;

    # --- Opção 2: Descompactar tudo ---
    2)
        echo "--- 2. Descompactar TODOS os arquivos ---"
        read -p "Qual arquivo .tar.gz deseja descompactar? " ARQUIVO_PARA_DESCOMPACTAR

        if [ ! -f "$ARQUIVO_PARA_DESCOMPACTAR" ]; then
            echo "Erro: Arquivo '$ARQUIVO_PARA_DESCOMPACTAR' não encontrado!"
        else 
            # Define o destino
            DESTINO="/home/restore"

            # Cria o diretório de destino se não existir
            mkdir -p "$DESTINO"

            # Comando baseado no exemplo: (tar -zxvf)
            tar -zxvf "$ARQUIVO_PARA_DESCOMPACTAR" -C "$DESTINO"

            echo "Sucesso! Arquivos descompactados em '$DESTINO'."
        fi
        ;;
    
    # --- Opção 3: Descompactar um arquivo ---
        3)
            echo "--- 3. Descompactar um arquivo ---"
            read -p "Qual arquivo .tar.gz deseja abrir?: " ARQUIVO_COMPACTADO
            read -p "Qual arquivo específico deseja extrair (ex: home/scripts/agenda)?: " ARQUIVO_ESPECIFICO
            
            if [ ! -f "$ARQUIVO_COMPACTADO" ]; then
                echo "Erro: Arquivo '$ARQUIVO_COMPACTADO' não encontrado."
            else
                tar -xvzf "$ARQUIVO_COMPACTADO" "$ARQUIVO_ESPECIFICO"

            if [ $? -eq 0 ]; then
                echo "Sucesso! Arquivo '$ARQUIVO_ESPECIFICO' extraído."
            else
                echo "Erro: Não foi possível extrair '$ARQUIVO_ESPECIFICO'. Verifique se o caminho está correto."
            fi
        fi
        ;;

    # --- Opção 4: Listar arquivos do backup ---
        4)
            echo "--- 4. Listar Conteúdo do Backup (tar.gz) ---"
            read -p "Qual arquivo .tar.gz deseja listar?: " ARQUIVO_PARA_LISTAR
                
            if [ ! -f "$ARQUIVO_PARA_LISTAR" ]; then
                echo "Erro: Arquivo '$ARQUIVO_PARA_LISTAR' não encontrado."
            else
                echo "--- Conteúdo de '$ARQUIVO_PARA_LISTAR' ---"
                tar -tf "$ARQUIVO_PARA_LISTAR"
                echo "-------------------------------------"
                echo "Listagem concluída."
            fi
            ;;

    # --- Opção 5: Sair ---
        5)
            echo "Saindo do script. Até logo!"
            exit 0 # 'exit 0' significa saída bem-sucedida
            ;;
    
    # --- Padrão (Opção Inválida) ---
        *)
            # Mensagem de erro para opções inválidas 
            echo "Erro: '$OPCAO' não é uma opção válida. Por favor, escolha 1, 2, 3, 4 ou 5."
            ;;
    esac

    # Pausa e loop
    read -p "Pressione [Enter] para retornar ao menu..."
    menu_principal # Chama a função novamente para criar o loop
}

# --- Início do Script ---
menu_principal