
# Variables principales
VENV_DIR = .venv
INVENTORY = inventories/lab/hosts.yml
PLAYBOOK = playbooks/00_setup_base.yml
VAULT_PASS_FILE = .vault_pass.txt

# Detección automática del binario ansible dentro del venv
ANSIBLE = $(VENV_DIR)/bin/ansible
ANSIBLE_PLAYBOOK = $(VENV_DIR)/bin/ansible-playbook
ANSIBLE_LINT = $(VENV_DIR)/bin/ansible-lint
ANSIBLE_GALAXY = $(VENV_DIR)/bin/ansible-galaxy


# Crear entorno virtual e instalar dependencias base
venv:
	@echo "🧩 Creando entorno virtual..."
	python3 -m venv $(VENV_DIR)
	@echo "📦 Activando entorno y actualizando pip..."
	$(VENV_DIR)/bin/pip install --upgrade pip
	@echo "⚙️ Instalando Ansible y ansible-lint..."
	$(VENV_DIR)/bin/pip install ansible ansible-lint
	@echo "✅ Entorno virtual configurado correctamente."

# Instalar colecciones desde requirements.yml
deps:
	@echo "📦 Instalando colecciones desde requirements.yml..."
	$(ANSIBLE_GALAXY) collection install -r requirements.yml
	@echo "✅ Dependencias instaladas correctamente."

# Ejecutar ansible-lint con soporte para Vault
lint:
	@echo "🔍 Ejecutando ansible-lint..."
	@if [ -f $(VAULT_PASS_FILE) ]; then \
		$(ANSIBLE_LINT) --vault-password-file $(VAULT_PASS_FILE); \
	else \
		$(ANSIBLE_LINT); \
	fi

# Verificar sintaxis de playbooks
check:
	@echo "🧠 Verificando sintaxis del playbook..."
	@if [ -f $(VAULT_PASS_FILE) ]; then \
		$(ANSIBLE_PLAYBOOK) --syntax-check $(PLAYBOOK) --vault-password-file $(VAULT_PASS_FILE); \
	else \
		$(ANSIBLE_PLAYBOOK) --syntax-check $(PLAYBOOK) --ask-vault-pass; \
	fi

# Ejecutar playbook principal con soporte Vault
run:
	@echo "🚀 Ejecutando playbook principal..."
	@if [ -f $(VAULT_PASS_FILE) ]; then \
		$(ANSIBLE_PLAYBOOK) -i $(INVENTORY) $(PLAYBOOK) --vault-password-file $(VAULT_PASS_FILE); \
	else \
		$(ANSIBLE_PLAYBOOK) -i $(INVENTORY) $(PLAYBOOK) --ask-vault-pass; \
	fi

# Limpiar archivos temporales y caché
clean:
	@echo "🧹 Limpiando archivos temporales..."
	rm -rf __pycache__ cache .ansible *.retry *.log
	@echo "🧼 Limpieza completada."

# Ayuda general
help:
	@echo ""
	@echo "📘 Comandos disponibles:"
	@echo "  make venv   → Crear entorno virtual e instalar Ansible"
	@echo "  make deps   → Instalar colecciones Galaxy (desde requirements.yml)"
	@echo "  make lint   → Ejecutar ansible-lint con soporte Vault"
	@echo "  make check  → Verificar sintaxis del playbook"
	@echo "  make run    → Ejecutar playbook principal con soporte Vault"
	@echo "  make clean  → Eliminar cachés y archivos temporales"
	@echo ""

.PHONY: venv deps lint check run clean help
