.PHONY: all help init plan apply apply-auto-approve destroy clean fmt validate docs pre-commit test test-unit test-integration test-full test-image

# Define o diretório onde os comandos do terraform serão executados.
# Padrões: examples/default e examples/complete
# Uso: make plan DIR=./examples/default
DIR ?= examples/default
DIR2 ?= examples/complete

# Se a chave da API não estiver definida no ambiente, usa uma chave mock para permitir que make plan execute sem interrupção interativa
export MGC_API_KEY ?= 00000000-0000-4000-8000-000000000000

help:
	@echo "=========================================================="
	@echo " Comandos disponíveis no Makefile"
	@echo "=========================================================="
	@echo "  make all              Executa docs, fmt, pre-commit, init, validate e plan"
	@echo "  make init             Inicializa o módulo raiz e os exemplos"
	@echo "  make validate         Valida a sintaxe HCL da raiz e dos exemplos"
	@echo "  make fmt              Formata recursivamente todos os arquivos .tf"
	@echo "  make plan             Gera plano nos diretórios de exemplos ($(DIR) e $(DIR2))"
	@echo "  make apply            Aplica as mudanças nos exemplos ($(DIR) e $(DIR2))"
	@echo "  make apply-auto-approve Aplica as mudanças nos exemplos sem confirmação manual"
	@echo "  make destroy          Destrói recursos criados pelos exemplos"
	@echo "  make docs             Atualiza a documentação via terraform-docs"
	@echo "  make pre-commit       Executa o pre-commit hooks em todos os arquivos"
	@echo "  make test             Executa os testes nativos do Terraform (terraform test)"
	@echo "  make test-image       Testa login, push e pull de imagem de container no registry criado"
	@echo "  make test-full        Executa o pipeline completo: fmt, validate, pre-commit, test, plan, apply, push/pull, sleep 60s e destroy"
	@echo "  make clean            Remove caches, arquivos de lock e arquivos .tfstate locais"

all: docs fmt pre-commit init validate plan

init:
	@echo "Inicializando Terraform no módulo raiz e exemplos..."
	terraform init -upgrade
	@if [ -d "$(DIR)" ]; then cd $(DIR) && terraform init -upgrade && cd -; fi
	@if [ -d "$(DIR2)" ]; then cd $(DIR2) && terraform init -upgrade && cd -; fi

plan:
	@echo "Gerando plano de execução nos exemplos..."
	@if [ -d "$(DIR)" ]; then cd $(DIR) && terraform plan $(TF_ARGS) && cd -; fi
	@if [ -d "$(DIR2)" ]; then cd $(DIR2) && terraform plan $(TF_ARGS) && cd -; fi

apply:
	@echo "Aplicando mudanças nos exemplos..."
	@if [ -d "$(DIR)" ]; then cd $(DIR) && terraform apply $(TF_ARGS) && cd -; fi
	@if [ -d "$(DIR2)" ]; then cd $(DIR2) && terraform apply $(TF_ARGS) && cd -; fi

apply-auto-approve:
	@echo "Aplicando mudanças nos exemplos com auto-approve..."
	@if [ -d "$(DIR)" ]; then cd $(DIR) && terraform apply -auto-approve $(TF_ARGS) && cd -; fi
	@if [ -d "$(DIR2)" ]; then cd $(DIR2) && terraform apply -auto-approve $(TF_ARGS) && cd -; fi

destroy:
	@echo "Destruindo recursos criados nos exemplos..."
	@if [ -d "$(DIR)" ]; then cd $(DIR) && terraform destroy -auto-approve && cd -; fi
	@if [ -d "$(DIR2)" ]; then cd $(DIR2) && terraform destroy -auto-approve && cd -; fi

fmt:
	@echo "Formatando arquivos Terraform recursivamente..."
	terraform fmt -recursive

validate:
	@echo "Validando configurações Terraform..."
	terraform validate
	@if [ -d "$(DIR)" ]; then cd $(DIR) && terraform validate && cd -; fi
	@if [ -d "$(DIR2)" ]; then cd $(DIR2) && terraform validate && cd -; fi

test:
	@echo "Executando testes nativos com terraform test..."
	terraform test

test-unit:
	@echo "Executando testes unitários mockados..."
	terraform test -filter=tests/unit.tftest.hcl

test-integration:
	@echo "Executando testes de integração E2E..."
	terraform test -filter=tests/integration.tftest.hcl

test-unit-integration: test

test-image:
	@echo "Iniciando teste de push e pull de imagem no registry criado em $(DIR)..."
	@REGISTRY_NAME=$$(cd $(DIR) && terraform output -raw registry_name 2>/dev/null); \
	if [ -z "$$REGISTRY_NAME" ]; then \
		echo "Erro: Não foi possível obter registry_name em $(DIR). Certifique-se de que o apply foi executado."; \
		exit 1; \
	fi; \
	ENDPOINT="container-registry.br-se1.magalu.cloud"; \
	IMAGE="alpine:latest"; \
	TARGET_TAG="$$ENDPOINT/$$REGISTRY_NAME/test-e2e:latest"; \
	echo "-> Baixando imagem base $$IMAGE..."; \
	docker pull $$IMAGE || exit 1; \
	echo "-> Marcando imagem como $$TARGET_TAG..."; \
	docker tag $$IMAGE $$TARGET_TAG || exit 1; \
	echo "-> Enviando imagem para o registry Magalu Cloud (push)..."; \
	docker push $$TARGET_TAG || exit 1; \
	echo "-> Imagem enviada com sucesso! Removendo tag local para validar o download..."; \
	docker rmi $$TARGET_TAG || true; \
	echo "-> Baixando imagem do registry Magalu Cloud (pull)..."; \
	docker pull $$TARGET_TAG || exit 1; \
	echo "-> Limpando tag de teste local..."; \
	docker rmi $$TARGET_TAG || true; \
	echo "=========================================================="; \
	echo "  Teste de push e pull concluído com sucesso!"; \
	echo "=========================================================="

test-full: fmt validate pre-commit test plan apply-auto-approve test-image
	@echo "Aguardando 60 segundos antes de destruir os recursos criados..."
	sleep 120
	@$(MAKE) destroy
	@echo "=========================================================="
	@echo "  Teste completo E2E concluído com sucesso!"
	@echo "  (fmt, validate, pre-commit, test, plan, apply, push/pull e destroy)"
	@echo "=========================================================="

clean:
	@echo "Limpando arquivos de cache (.terraform), locks e estados..."
	find . -type d -name ".terraform" -prune -exec rm -rf {} +
	find . -type f -name ".terraform.lock.hcl" -delete
	find . -type f -name "*.tfstate" -delete
	find . -type f -name "*.tfstate.backup" -delete

pre-commit:
	@echo "Executando pre-commit hooks..."
	pre-commit run --all-files

docs:
	@echo "Gerando documentação com terraform-docs..."
	terraform-docs .
	@if [ -d "$(DIR)" ]; then cd $(DIR) && terraform-docs markdown table --output-file README.md . && cd -; fi
	@if [ -d "$(DIR2)" ]; then cd $(DIR2) && terraform-docs markdown table --output-file README.md . && cd -; fi
