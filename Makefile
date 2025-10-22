init:
	python3 -m venv .venv && source .venv/bin/activate && pip install -r requirements.txt

ping:
	ansible -i inventories/lab/hosts.yml linux -m ping

setup:
	ansible-playbook playbooks/00_setup_base.yml
