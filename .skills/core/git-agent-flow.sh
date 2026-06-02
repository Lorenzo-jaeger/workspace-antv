#!/bin/bash
# .skills/core/git-agent-flow.sh
# Automação de criação de Branch, Commit e Push para o Agente de IA

# Garante que estamos na raiz de um repositório git
if ! git rev-parse --is-inside-work-tree > /dev/null 2>&1; then
  echo "Erro: Este diretório não é um repositório Git."
  exit 1
fi

# Recebe os parâmetros do agente ou do usuário
TYPE=$1      # feat, fix, chore, refactor
SCOPE=$2     # api, ui, db, auth
MESSAGE=$3   # Descrição curta
BRANCH_NAME=$4 # Nome da branch a ser criada

if [ -z "$TYPE" ] || [ -z "$MESSAGE" ] || [ -z "$BRANCH_NAME" ]; then
  echo "Uso correto: ./git-agent-flow.sh [tipo] [escopo ou 'none'] [mensagem] [nome-da-branch]"
  exit 1
fi

# 1. Cria e muda para a nova branch
git checkout -b "$BRANCH_NAME"

# 2. Formata o commit padrão
if [ "$SCOPE" == "none" ]; then
  COMMIT_MSG="$TYPE: $MESSAGE"
else
  COMMIT_MSG="$TYPE($SCOPE): $MESSAGE"
fi

# 3. Adiciona as mudanças e realiza o commit
git add .
git commit -m "$COMMIT_MSG"

# 4. Envia para o repositório remoto
CURRENT_REMOTE=$(git remote | head -n 1)
if [ -z "$CURRENT_REMOTE" ]; then
  echo "Aviso: Nenhum repositório remoto configurado. Commit feito localmente."
else
  git push -u "$CURRENT_REMOTE" "$BRANCH_NAME"
  echo "Sucesso: Código commitado e enviado para a branch $BRANCH_NAME!"
fi
