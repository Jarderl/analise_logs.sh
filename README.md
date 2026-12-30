![Infográfico - Análise de Logs de Segurança em Bash](./infografico.png)


# Script de Análise de Logs de Segurança (Bash)

Script simples desenvolvido em Shell Script utilizando comandos nativos do Linux (`grep`, `cut`, `sort`, `uniq`, `head`, `tail`) para identificar possíveis ataques e comportamentos suspeitos em arquivos de log de servidores web.

## Funcionalidades
1. Detecção de tentativas de XSS (Cross-Site Scripting)
2. Detecção de tentativas de SQL Injection
3. Varredura de diretórios (Directory Traversal)
4. Identificação de User-Agents de scanners conhecidos
5. Acesso a arquivos sensíveis (`.env`, `.git`, `.htaccess`, `.bak`)
6. Detecção de força bruta por volume de erros `404`
7. Primeiro e último acesso de um IP suspeito
8. Levantamento de User-Agents por IP
9. Contagem total de requisições por IP
10. Busca por acesso a um arquivo específico

## Como usar
```bash
chmod +x analise_logs.sh
./analise_logs.sh
```

