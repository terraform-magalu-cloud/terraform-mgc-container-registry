# Plano de Reestruturação e Padronização: `terraform-mgc-container-registry`

Este documento estabelece o plano detalhado de modernização, refatoração e padronização do módulo Terraform para o **Container Registry da Magalu Cloud (`mgc`)**, alinhando-o às melhores práticas da HashiCorp, ao ecossistema `terraform-magalu-cloud` e aos recursos do provedor oficial (`MagaluCloud/mgc >= 0.56.0`).

---

## 1. Visão Geral e Objetivos

* **Eliminar Antipatterns**: Remover a declaração de blocos `provider` no código raiz do módulo.
* **Implementação Real dos Recursos**: Substituir o template vazio pelos recursos oficiais de Container Registry (`mgc_container_registries`, `mgc_container_registry_member`, `mgc_container_registry_proxy_cache`, `mgc_container_credentials`).
* **Padronização de Nomenclatura e Estrutura**: Adotar convenções oficiais (`versions.tf` no plural, `examples/` no plural com subdiretórios de cenários).
* **Robustez e Tipagem**: Implementar validações de regex para nomes de recursos, tipagem estrita e documentação clara via `terraform-docs`.
* **Automação de CI/CD**: Reativar validação semântica de commits/PRs e pipelines de pre-commit e release automática.

---

## 2. Arquitetura Alvo do Repositório

```text
terraform-mgc-container-registry/
├── .github/
│   ├── ISSUE_TEMPLATE/
│   │   ├── bug_report.md
│   │   └── feature_request.md
│   └── workflows/
│       ├── pr-validate.yaml         # Validação de conventional commits em PRs
│       ├── pre-commit.yaml          # Testes estáticos, tflint, fmt e terraform-docs
│       └── release.yaml             # Semantic-release com changelog automático
├── docs/
│   ├── .header.md                   # Cabeçalho da documentação (badges, descrição)
│   └── .footer.md                   # Rodapé com licença e links de contribuição
├── examples/
│   ├── default/                     # Exemplo mínimo de criação de um Container Registry
│   │   ├── main.tf
│   │   ├── outputs.tf
│   │   ├── variables.tf
│   │   └── versions.tf
│   └── complete/                    # Exemplo completo com proxy cache e membros RBAC
│       ├── main.tf
│       ├── outputs.tf
│       ├── variables.tf
│       └── versions.tf
├── .editorconfig                    # Padrão de indentação e charset
├── .gitignore                       # Regras para Terraform e arquivos locais
├── .pre-commit-config.yaml          # Hooks locais de validação
├── .releaserc.json                  # Regras de release semântica
├── .terraform-docs.yml              # Configuração do gerador de documentação
├── CHANGELOG.md                     # Registro de versões (gerado pelo semantic-release)
├── LICENSE                          # Licença Apache 2.0
├── README.md                        # Documentação pública principal
├── main.tf                          # Definição dos recursos mgc_container_*
├── variables.tf                     # Declaração de inputs com validação
├── outputs.tf                       # Exportação de IDs, dados e credenciais
└── versions.tf                      # Restrições de versão do Terraform e provider
```

---

## 3. Fases de Execução

```mermaid
flowchart LR
    A["Fase 1: Limpeza & Padronização de Arquivos"] --> B["Fase 2: Implementação HCL (Core)"]
    B --> C["Fase 3: Criação dos Exemplos"]
    C --> D["Fase 4: CI/CD & Documentação"]
    D --> E["Fase 5: Verificação & Entrega"]
```

### Fase 1: Limpeza e Padronização Estrutural
- [ ] Renomear `version.tf` para `versions.tf`.
- [ ] Remover o diretório legado `example/` e criar `examples/basic/` e `examples/complete/`.
- [ ] Criar `.editorconfig` com padrões de formatação UTF-8 e 2 espaços.
- [ ] Revisar `.gitignore` para garantir que arquivos temporários de testes não sejam versionados.

### Fase 2: Implementação HCL do Módulo (Core)
- [ ] **`versions.tf`**:
  - Definir `terraform >= 1.5.0`.
  - Definir `required_providers`: `mgc` com versão `>= 0.56.0` (removendo `time` desnecessário).
- [ ] **`variables.tf`**:
  - `create`: bool (controla provisionamento dos recursos, default `true`).
  - `name`: string (nome do registry com bloco `validation` por regex).
  - `proxy_cache_id`: string (ID de um proxy cache pré-existente).
  - `create_proxy_cache`: bool (opção para criar proxy cache dedicado).
  - `proxy_cache_name`: string (nome do proxy cache caso seja criado).
  - `members`: map de objetos para gestão de RBAC (`user_id`, `role`).
  - `fetch_credentials`: bool (indica se deve carregar data source de credenciais).
- [ ] **`main.tf`**:
  - Remover bloco `provider "mgc"`.
  - Adicionar recurso principal `mgc_container_registries`.
  - Adicionar recurso condicional `mgc_container_registry_proxy_cache`.
  - Adicionar recurso `mgc_container_registry_member` com `for_each` baseado em `var.members`.
  - Adicionar data source condicional `mgc_container_credentials`.
- [ ] **`outputs.tf`**:
  - `id`: UUID do Container Registry.
  - `name`: Nome do Container Registry.
  - `proxy_cache_id`: ID do proxy cache associado.
  - `members`: Mapa com IDs e dados dos membros vinculados.
  - `credentials`: Credenciais de acesso para Docker CLI / Kubernetes (marcado como `sensitive = true`).

### Fase 3: Exemplos Práticos
- [ ] **`examples/default/`**:
  - Configuração do provider e chamada simples ao módulo (`source = "../../"`).
  - Outputs básicos (`id`, `name`).
- [ ] **`examples/complete/`**:
  - Criação de Container Registry com membros associados e proxy cache.
  - Demonstração do consumo de credenciais para pipelines.

### Fase 4: Automação e Documentação
- [ ] Descomentar e ajustar `.github/workflows/pr-validate.yaml` para validação semântica com Conventional Commits.
- [ ] Corrigir erro ortográfico em `docs/.header.md` (`## Sumary` -> `## Summary`) e incluir badges de versão e CI.
- [ ] Atualizar `.terraform-docs.yml` se necessário e regenerar `README.md`.

### Fase 5: Validação e Testes
- [ ] Executar `terraform fmt -check -recursive` em todos os diretórios.
- [ ] Validar conformidade de sintaxe e dependências.

---

## 4. Matriz de Variáveis e Outputs Planejados

### Inputs Planejados
| Nome | Tipo | Padrão | Descrição |
| :--- | :--- | :--- | :--- |
| `create` | `bool` | `true` | Determina se os recursos de container registry serão criados. |
| `name` | `string` | `null` | Nome do container registry (deve seguir as regras de regex do serviço). |
| `proxy_cache_id` | `string` | `null` | ID de um proxy cache existente para vincular ao registry. |
| `create_proxy_cache` | `bool` | `false` | Se verdadeiro, cria um recurso de proxy cache dedicado. |
| `proxy_cache_name` | `string` | `null` | Nome do proxy cache a ser criado quando `create_proxy_cache = true`. |
| `members` | `map(object)` | `{}` | Mapa de usuários e permissões a serem adicionados ao registry. |
| `fetch_credentials` | `bool` | `false` | Se verdadeiro, consulta e exporta as credenciais temporárias do registry. |

### Outputs Planejados
| Nome | Tipo | Sensível | Descrição |
| :--- | :--- | :--- | :--- |
| `id` | `string` | Não | ID único (UUID) do container registry provisionado. |
| `name` | `string` | Não | Nome do container registry provisionado. |
| `proxy_cache_id` | `string` | Não | ID do proxy cache associado ao registry. |
| `members` | `map` | Não | Mapa detalhando os membros e papéis configurados. |
| `credentials` | `object` | **Sim** | Credenciais (`username`, `password`, `email`) retornadas pelo provider. |
