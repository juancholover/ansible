# Ansible Lab – Ubuntu Server (ESXi)

Este proyecto automatiza la configuración inicial de un servidor Ubuntu Server
instalado en VMware ESXi.

## 🔹 Requisitos
- Ubuntu Server accesible por SSH
- Python y Ansible instalados en tu entorno local o WSL

## 🚀 Uso rápido
1. Edita `inventories/lab/hosts.yml` con la IP y usuario de tu servidor.
2. Prueba conexión:
   ```bash
   ansible -i inventories/lab/hosts.yml linux -m ping
