#!/bin/bash

# Solicita o caminho do arquivo de log ao usuário
read -p "Digite o caminho do arquivo de log (ex: access.log): " LOG_FILE

# Verifica se o arquivo realmente existe antes de continuar
if [ ! -f "$LOG_FILE" ]; then
    echo "Erro: Arquivo '$LOG_FILE' não encontrado!"
    exit 1
fi

# Loop do menu interativo
while true; do
    echo ""
    echo "======================================================="
    echo "         MENU DE ANÁLISE DE LOGS DE SEGURANÇA          "
    echo "======================================================="
    echo " 1 - Detectar possíveis ataques de XSS"
    echo " 2 - Detectar tentativas de SQL Injection"
    echo " 3 - Detectar varredura de diretórios (Directory Traversal)"
    echo " 4 - Detectar possíveis ataques por scanners (User-Agent)"
    echo " 5 - Identificar acesso a arquivos sensíveis (.env, .git, etc.)"
    echo " 6 - Detectar força bruta a arquivos/pastas (Top Erros 404)"
    echo " 7 - Primeiro e último acesso de um IP suspeito"
    echo " 8 - Localizar User-Agent utilizado por um IP suspeito"
    echo " 9 - Listar IPs e verificar o número de requisições"
    echo "10 - Localizar acesso a um arquivo sensível específico"
    echo " 0 - Sair"
    echo "======================================================="
    read -p "Escolha uma opção [0-10]: " OPCAO
    echo ""

    case $OPCAO in
        1)
            echo "[+] Buscando tentativas de XSS..."
            grep -iE "<script|%3Cscript" "$LOG_FILE"
            ;;
        2)
            echo "[+] Buscando tentativas de SQL Injection..."
            grep -iE "union|select|insert|drop|%27|%22" "$LOG_FILE"
            ;;
        3)
            echo "[+] Buscando tentativas de Directory Traversal..."
            grep -E "\.\./|\.\.%2f" "$LOG_FILE"
            ;;
        4)
            echo "[+] Buscando User-Agents de scanners conhecidos..."
            grep -iE "nikto|nmap|sqlmap|acunetix|curl|masscan|python" "$LOG_FILE"
            ;;
        5)
            echo "[+] Buscando tentativas de acesso a arquivos sensíveis..."
            grep -iE "\.env|\.git|\.htaccess|\.bak" "$LOG_FILE"
            ;;
        6)
            echo "[+] Top 10 IPs com mais erros 404 (Possível Brute Force):"
            grep " 404 " "$LOG_FILE" | cut -d ' ' -f 1 | sort | uniq -c | sort -nr | head
            ;;
        7)
            read -p "Digite o IP suspeito: " IP
            echo "[+] Primeiro acesso do IP $IP:"
            grep "$IP" "$LOG_FILE" | head -n1
            echo "[+] Último acesso do IP $IP:"
            grep "$IP" "$LOG_FILE" | tail -n1
            ;;
        8)
            read -p "Digite o IP suspeito: " IP
            echo "[+] User-Agents utilizados pelo IP $IP:"
            grep "$IP" "$LOG_FILE" | cut -d '"' -f 6 | sort | uniq
            ;;
        9)
            echo "[+] Contagem de requisições por IP:"
            cat "$LOG_FILE" | cut -d ' ' -f 1 | sort | uniq -c | sort -nr
            ;;
        10)
            read -p "Digite o nome do arquivo sensível (ex: admin.php, config): " ARQUIVO
            echo "[+] Buscando acessos ao arquivo '$ARQUIVO':"
            grep "$ARQUIVO" "$LOG_FILE"
            ;;
        0)
            echo "Encerrando o script. Até logo!"
            break
            ;;
        *)
            echo "Opção inválida! Tente novamente."
            ;;
    esac
done
