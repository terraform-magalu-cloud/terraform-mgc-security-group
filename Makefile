.PHONY: all init plan apply destroy clean fmt validate test docs update-badges pre-commit

# Se a chave da API não estiver definida no ambiente, usa uma chave mock para permitir que make plan execute sem interrupção interativa
export MGC_API_KEY ?= 00000000-0000-4000-8000-000000000000

# Define o diretório onde os comandos do terraform serão executados.
# Padrões: examples/default e examples/complete
# Uso: make plan DIR=./examples/default
DIR ?= examples/default
DIR2 ?= examples/complete

# Argumentos adicionais para terraform plan/apply (mocka api_key se não estiver definida via tfvars)
TF_ARGS ?= -var="api_key=$(MGC_API_KEY)"

all: docs fmt pre-commit init validate test plan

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

destroy:
	@echo "Destruindo recursos em $(DIR)..."
	@if [ -d "$(DIR)" ]; then cd $(DIR) && terraform destroy -auto-approve $(TF_ARGS) && cd -; fi
	@if [ -d "$(DIR2)" ]; then cd $(DIR2) && terraform destroy -auto-approve $(TF_ARGS) && cd -; fi

fmt:
	@echo "Formatando arquivos Terraform recursivamente..."
	terraform fmt -recursive

validate:
	@echo "Validando configuração..."
	terraform validate
	@if [ -d "$(DIR)" ]; then cd $(DIR) && terraform validate && cd -; fi
	@if [ -d "$(DIR2)" ]; then cd $(DIR2) && terraform validate && cd -; fi

test:
	@echo "Executando suíte de testes automatizados do Terraform..."
	terraform test

clean:
	@echo "Limpando arquivos de cache (.terraform), locks e estados..."
	find . -type d -name ".terraform" -prune -exec rm -rf {} +
	find . -type f -name ".terraform.lock.hcl" -delete
	find . -type f -name "*.tfstate" -delete
	find . -type f -name "*.tfstate.backup" -delete
	find . -type f -name "*.terraform.lock.hcl" -delete

pre-commit:
	@echo "Executando pre-commit hooks (ignorando exemplos incorretos/antipatterns)..."
	pre-commit run --all-files

update-badges:
	@echo "Atualizando versões nos badges em docs/.header.md a partir de version.tf..."
	@python3 scripts/update-badges.py

docs: update-badges
	@echo "Gerando documentação com terraform-docs..."
	terraform-docs .
	@python3 -c 'for p in ["README.md"]: (lambda f: f.write(b"\n") if not open(p, "rb").read().endswith(b"\n") else None)(open(p, "ab"))'
	@if [ -d "$(DIR)" ]; then cd $(DIR) && terraform-docs markdown table --output-file README.md . && cd -; fi
	@if [ -d "$(DIR2)" ]; then cd $(DIR2) && terraform-docs markdown table --output-file README.md . && cd -; fi
