import json
import yaml

# Загружаем IP из JSON
with open("vm_ips.json") as f:
    ips = json.load(f)

# Формируем структуру inventory
inventory = {
    "clickhouse": {
        "hosts": {
            "chouse": {
                "ansible_host": ips["chouse"],
                "ansible_user": "ubuntu",
                "ansible_ssh_private_key_file": "~/.ssh/id_ed25519@ansible",
                "ansible_python_interpreter": "/usr/bin/python3",
                "ansible_ssh_common_args": "-o StrictHostKeyChecking=no",
                "ansible_become": True,
                "ansible_become_method": "sudo"
            }
        }
    },
    "lighthouse": {
        "hosts": {
            "lhouse": {
                "ansible_host": ips["lhouse"],
                "ansible_user": "ubuntu",
                "ansible_ssh_private_key_file": "~/.ssh/id_ed25519@ansible",
                "ansible_python_interpreter": "/usr/bin/python3",
                "ansible_ssh_common_args": "-o StrictHostKeyChecking=no",
            }
        }
    },
    "vector": {
        "hosts": {
            "vector_server": {
                "ansible_host": ips["vector"],
                "ansible_user": "ubuntu",
                "ansible_ssh_private_key_file": "~/.ssh/id_ed25519@ansible",
                "ansible_python_interpreter": "/usr/bin/python3",
                "ansible_ssh_common_args": "-o StrictHostKeyChecking=no",
                "ansible_become": True,
                "ansible_become_method": "sudo"
            }
        }
    }
}

# Сохраняем inventory в файл hosts
with open("hosts", "w") as f:
    yaml.dump(inventory, f, sort_keys=False)

print("Файл hosts с инвентарем создан успешно!")
