# Antigravity Workspace - Guia de Arquitetura e Organização

Este repositório foi estruturado utilizando princípios de desenvolvimento orientados a agentes (Agentic IDE) e Separação de Conceitos (SoC). Este documento descreve detalhadamente o papel de cada pasta e arquivo no ambiente, servindo de guia tanto para **desenvolvedores humanos** quanto para **modelos de Inteligência Artificial** que operem neste workspace.

---

## 1. Arquitetura de Diretórios

A estrutura organizacional do workspace é composta pelas seguintes pastas principais:

```text
/workspace
├── .antigravity/            # Configurações globais do ambiente e comportamento do IDE
│   ├── system-rules.md     # Regras globais de conduta e padrões para as LLMs
│   └── tools.json          # Registro de ferramentas personalizadas e servidores MCP
│
├── .skills/                # Habilidades personalizadas, scripts e automações (Livre Uso)
│   ├── core/               # Scripts globais, helpers de terminal e automações de SO
│   ├── code-generation/    # Templates estruturados de código, prompts e boilerplates
│   └── integrations/       # Conexões externas (AWS, WhatsApp, BI, Webhooks)
│
├── .mcp/                   # Model Context Protocol - Servidores de contexto locais
│
└── projects/               # Diretório raiz para projetos, microsserviços e apps individuais
```

---

## 2. Descrição das Pastas e Seus Propósitos

### 📂 `.antigravity/` (Configurações do IDE)
Esta pasta armazena o cérebro operacional do IDE. Ela dita as regras de como os agentes autônomos devem agir e quais ferramentas têm disponíveis.
*   [system-rules.md](file:///home/celjaeger/.gemini/antigravity-ide/scratch/workspace/.antigravity/system-rules.md): Define princípios de design limpo, otimização de tokens (evitar leitura desnecessária de arquivos) e padrões estéticos. **Todos os agentes devem ler este arquivo antes de trabalhar.**
*   [tools.json](file:///home/celjaeger/.gemini/antigravity-ide/scratch/workspace/.antigravity/tools.json): Declaração de ferramentas personalizadas e registro de servidores MCP que estendem as capacidades originais do modelo.

### 📂 `.skills/` (Habilidades do Usuário e Scripts Reutilizáveis)
Esta pasta é **de livre uso do usuário**. Qualquer script, atalho, automação ou template que você queira disponibilizar no workspace para facilitar o seu trabalho (ou para que o agente utilize sob demanda) deve ser colocado aqui. Ela se divide em:

*   📂 **`core/`**: Destinada a ferramentas executáveis e utilitários globais do sistema.
    *   *Exemplos de uso:* Scripts bash para automação de commits padronizados no Git (Conventional Commits), scripts de backup, helpers de limpeza de cache local, configuradores de ambiente.
*   📂 **`code-generation/`**: Contém templates estruturados e prompts de geração de código.
    *   *Exemplos de uso:* Estruturas prontas de arquivos (boilerplates) para novas classes, configurações do Docker, arquivos de testes unitários ou padrões de arquitetura (Clean Architecture, DDD, MVC). Os agentes de IA usam estes templates para gerar código idêntico ao padrão desejado pelo projeto.
*   📂 **`integrations/`**: Centraliza rotinas, documentações rápidas, payloads e scripts de integração com plataformas externas.
    *   *Exemplos de uso:* Configurações de conexão para serviços em nuvem (ex: AWS CLI profiles, Buckets S3), webhooks e payloads estruturados para a API do WhatsApp Business, conexões com banco de dados de Business Intelligence (BI) e telemetria.

### 📂 `.mcp/` (Model Context Protocol)
Esta pasta é dedicada à integração com o **Model Context Protocol (MCP)**.
*   **O que é e para que serve:** O MCP permite conectar fontes de dados externas e utilitários do sistema operacional de forma que o desenvolvedor precise apenas definir a configuração estruturada (JSON) ou fornecer chaves de API/credenciais no [tools.json](file:///home/celjaeger/.gemini/antigravity-ide/scratch/workspace/.antigravity/tools.json).
*   **Papel da LLM:** Uma vez configurado o servidor MCP correspondente em `.mcp/` e declarado no `.antigravity/tools.json`, **a própria LLM (o modelo de IA) fica encarregada de executar as chamadas, interpretar os dados e gerenciar a execução** em segundo plano. Não há necessidade de criar códigos ad-hoc manuais de integração de APIs para o agente usar seus dados.

### 📂 `projects/` (Projetos e Aplicações)
Aqui reside o código-fonte real das suas aplicações, serviços e microsserviços. Cada projeto dentro deste diretório é isolado.
*   **Isolamento:** Cada projeto (`projects/meu-app-1/`) pode conter sua própria pilha tecnológica (ex: React, Python, Node, Go) e suas próprias dependências.
*   **Contexto Específico:** Para que os agentes programem corretamente no projeto, recomenda-se criar uma subpasta local `.antigravity/` dentro do diretório do projeto contendo um arquivo `project-rules.md`. Isso permite que o agente siga regras específicas de arquitetura local sem misturar com outros projetos.

---

## 3. Diretrizes de Trabalho (Como Agentes e Humanos Devem Agir)

1.  **Antes de começar a codificar**: Sempre analise as regras globais descritas em [.antigravity/system-rules.md](file:///home/celjaeger/.gemini/antigravity-ide/scratch/workspace/.antigravity/system-rules.md).
2.  **Economia de Contexto (Tokens)**: Não leia arquivos inteiros de projetos se puder usar comandos de busca indexada (`grep_search` ou `grep`). Otimize as buscas para evitar poluição do contexto operacional das LLMs.
3.  **Habilidades Novas**: Se você criar uma rotina de automação no terminal que planeja usar mais vezes, adicione um script correspondente em `.skills/core/`. Desta forma, na próxima execução, qualquer modelo de IA poderá rodar o script diretamente em vez de recriar os comandos.
4.  **Criação de Projetos**: Ao iniciar um projeto em `projects/`, lembre-se de escrever um `README.md` detalhando a stack do projeto, comandos de build e portas locais utilizadas para facilitar a inicialização de tarefas pelo agente.
