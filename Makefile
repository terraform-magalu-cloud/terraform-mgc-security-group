.PHONY: all init plan apply destroy clean fmt validate test docs update-badges pre-commit

# Se a chave da API não estiver definida no ambiente, usa uma chave mock para permitir que make plan execute sem interrupção interativa
export MGC_API_KEY ?= 00000000-0000-4000-8000-000000000000

# Define o diretório onde os comandos do terraform serão executados.
# Padrão: examples/ (comum para testar módulos)
# Uso: make plan DIR=./caminho/do/exemplo
DIR ?= examples/

# Argumentos adicionais para terraform plan/apply (mocka api_key se não estiver definida via tfvars)
TF_ARGS ?= -var="api_key=$(MGC_API_KEY)"

all: docs fmt pre-commit init validate test plan

init:
	@echo "Inicializando Terraform em $(DIR)..."
	terraform init -upgrade
	cd $(DIR) && terraform init -upgrade && cd -

plan:
	@echo "Gerando plano de execução em $(DIR)..."
	cd $(DIR) && terraform plan $(TF_ARGS) && cd -

apply:
	@echo "Aplicando mudanças em $(DIR)..."
	cd $(DIR) && terraform apply -auto-approve && cd -

destroy:
	@echo "Destruindo recursos em $(DIR)..."
	cd $(DIR) && terraform destroy -auto-approve && cd -

fmt:
	@echo "Formatando arquivos Terraform recursivamente..."
	terraform fmt -recursive

validate:
	@echo "Validando configuração..."
	terraform validate
	cd $(DIR) && terraform validate && cd -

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
	@echo "Executando pre-commit hooks..."
	pre-commit run --all-files

update-badges:
	@echo "Atualizando versões nos badges em docs/.header.md a partir de version.tf..."
	@python3 -c '\
	import re, urllib.parse; \
	content = open("version.tf").read(); \
	tf_ver = re.search(r"required_version\s*=\s*\"([^\"]+)\"", content).group(1); \
	mgc_ver = re.search(r"mgc\s*=\s*\{[^}]*version\s*=\s*\"([^\"]+)\"", content, re.DOTALL).group(1); \
	tf_encoded = urllib.parse.quote(tf_ver, safe=""); \
	mgc_encoded = urllib.parse.quote(mgc_ver, safe=""); \
	header = open("docs/.header.md").read(); \
	header = re.sub(r"\[!\[Terraform Version\]\([^)]+\)\]", f"[![Terraform Version](https://img.shields.io/badge/Terraform-{tf_encoded}-623CE4.svg?logo=terraform&style=flat-square)]", header); \
	header = re.sub(r"\[!\[MGC Version\]\([^)]+\)\]", f"[![MGC Version](https://img.shields.io/badge/MGC%20Provider-{mgc_encoded}-0086FF.svg?style=flat-square)]", header); \
	open("docs/.header.md", "w").write(header); \
	print(f"-> Badges atualizados com Terraform: {tf_ver} | MGC Provider: {mgc_ver}")'

docs: update-badges
	@echo "Gerando documentação com terraform-docs..."
	terraform-docs .
	@printf "\n" >> README.md
	@if [ -d "$(DIR)" ]; then cd $(DIR) && terraform-docs markdown table . && printf "\n" >> README.md && cd -; fi
