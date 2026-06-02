# workspace-antv

Este repositório é o workspace pessoal do desenvolvedor **Lorenzo Jaeger**, estruturado especificamente para a **organização, gerenciamento e desenvolvimento de projetos e microsserviços individuais** utilizando automações baseadas em agentes no Antigravity IDE.

A arquitetura do ambiente foi planejada para isolar projetos individuais de suas respectivas ferramentas, habilidades e configurações de contexto de IA, aplicando as melhores práticas de Separação de Conceitos (SoC) e eficiência de desenvolvimento (DX).

---

## 1. Estrutura do Workspace

Este repositório está organizado da seguinte forma:

```text
/workspace
├── .antigravity/            # Configurações globais do ambiente de desenvolvimento e agentes
│   ├── system-rules.md     # Regras de comportamento globais (incluindo persona e segurança)
│   └── tools.json          # Cadastro de ferramentas personalizadas e servidores MCP
│
├── .skills/                # Habilidades personalizadas, scripts locais e boilerplates
│   ├── core/               # Scripts locais utilitários de sistema e automação Git
│   ├── code-generation/    # Boilerplates e templates estruturados de geração de código
│   └── integrations/       # Configurações e guias para conexão com APIs externas (AWS, WhatsApp)
│
├── .mcp/                   # Model Context Protocol - Servidores locais de contexto
│
└── projects/               # Diretório raiz para projetos, microsserviços e apps individuais
```

---

## 2. Propósito dos Diretórios

### 📁 `.antigravity/` (Configuração do IDE)
*   **[system-rules.md](file:///.antigravity/system-rules.md)**: Dita as regras globais de postura, comunicação e fluxo de versionamento Git do agente de IA, garantindo que o desenvolvimento siga o fluxo correto e com segurança de credenciais.
*   **[tools.json](file:///.antigravity/tools.json)**: Registra os servidores MCP e ferramentas customizadas ativas no IDE.

### 📁 `.skills/` (Habilidades do Usuário)
*   *Livre uso do desenvolvedor* para criar e guardar automações que simplificam o desenvolvimento.
*   **`core/`**: Scripts executáveis no SO, como automações de commit e push local.
*   **`code-generation/`**: Templates e boilerplates para criação ágil de módulos, classes e testes.
*   **`integrations/`**: Configurações de conexões de infraestrutura, bancos de dados, chaves de API e webhooks.

### 📁 `.mcp/` (Model Context Protocol)
*   Armazena e gerencia servidores locais que conectam fontes de dados ao IDE. Ao passar as configurações ou chaves de acesso no `tools.json`, a LLM assume o papel de executar as chamadas do protocolo de forma nativa e segura.

### 📁 `projects/` (Projetos Individuais)
*   Diretório destinado aos seus códigos-fonte reais de trabalho. Cada projeto em `projects/` deve possuir sua pasta própria, seu `README.md` de escopo técnico local e regras locais em `.antigravity/project-rules.md` caso necessite de regras de stack específicas.

---

## 3. Diretrizes de Segurança

*   **Vazamento de Credenciais**: Nunca commite tokens, segredos, senhas ou arquivos `.env` diretamente nas pastas deste repositório.
*   Use sempre o arquivo `.env` local para guardar variáveis de ambiente, o qual já está listado no `.gitignore` para proteção automática.
*   Caso precise declarar variáveis públicas de exemplo, adicione-as ao `.env.example`.
