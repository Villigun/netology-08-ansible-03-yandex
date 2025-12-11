terraform apply -auto-approve
bash ./scripts/generate_inventory.sh
# echo "Ожидание 30 секунд перед пингом хостов Ansible..."
# sleep 30
# ansible -i ../ansible/inventory/hosts all -m ping
ansible-playbook -i ../ansible/inventory/hosts ../ansible/playbooks/site.yml
