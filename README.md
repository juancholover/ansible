# 🧩 Proyecto Ansible-Lab

Automatización de configuración, administración y mantenimiento de servidores Linux y Windows.

---

## 🚀 Objetivo

Estandarizar configuraciones de laboratorio y prácticas de administración de sistemas mediante **Ansible**.

---

## 📁 Estructura
- **inventories/** → hosts, group_vars, host_vars por entorno (`lab`, `production`)
- **playbooks/** → tareas principales (base, usuarios, nginx, backups, etc.)
- **roles/** → código modular reusable (cada rol con tasks, defaults, handlers, meta)
- **files/** → scripts auxiliares (bash / powershell)
- **Makefile** → atajos para instalar, validar y ejecutar
- **ansible.cfg** → configuración base del entorno

---

## ⚙️ Comandos útiles

```bash
# Instalar dependencias
make deps

# Validar roles y playbooks
make lint

# Prueba en modo simulación
make check

# Ejecutar playbook base
make run
