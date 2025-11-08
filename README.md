# 🚀 Atividade de Shell Script - Sistemas Operacionais II

Este repositório contém os 5 scripts em Shell (`/bin/bash`) desenvolvidos para a atividade da disciplina de Sistemas Operacionais II.

Cada script foi criado para ser robusto, seguindo as boas práticas de programação, incluindo validação de entradas, verificação de dependências e fornecendo feedback claro ao usuário.

**Aluno:** Gabriel Danilo do Nascimento e Silva
**Professor:** Sandro Roberto Armelin
**Disciplina:** Sistemas Operacionais II

---

## 🛠 Pré-requisitos

Para que todos os scripts funcionem corretamente, o ambiente (Linux/WSL) deve possuir as seguintes ferramentas instaladas:

* **`rsync`**: Utilizado pelo script `rsync_script.sh` (Script 2).
* **`tar`**: Utilizado pelo script `menuCase_script.sh` (Script 5).

A maioria das distribuições já inclui o `tar`. Caso precise instalar o `rsync`:

* **Arch/Manjaro:** `sudo pacman -S rsync` (ou `yay -S rsync`)
* **Debian/Ubuntu:** `sudo apt install rsync`

---

## 🚀 Como Usar

Antes de executar, dê permissão de execução a todos os scripts. Pode fazer isso de uma só vez com o comando:

```bash
chmod +x *.sh