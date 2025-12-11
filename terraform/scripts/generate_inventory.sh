#!/bin/bash

# Скрипт для генерации Ansible inventory из Terraform output

set -e  # если что-то пошло не так — выходим

# Абсолютный путь к директории, где лежит этот скрипт
# $0 - путь к файлу скрипта
# dirname - получение директории из пути, удалением имени файла
# cd "$(dirname "$0")" - переход в директорию скрипта
# pwd - получение абсолютного пути к директории, откуда запущен скрипт
SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"

# Для отладки выводим путь к директории скрипта
echo ${SCRIPT_DIR}

# Путь к каталогу ansible/inventory относительно директории скрипта
INVENTORY_DIR="${SCRIPT_DIR}/../../ansible/inventory"

# Для отладки выводим путь к каталогу inventory
# echo ${INVENTORY_DIR}

# Создаём каталог, если его нет
mkdir -p "$INVENTORY_DIR"

# Получаем JSON с публичными IP
terraform output -json vm_public_ips > "${INVENTORY_DIR}/vm_ips.json"

# Переходим в папку Ansible
cd "$INVENTORY_DIR" || exit 1

# Генерируем inventory через Python скрипт, который должен там находиться
python3 "${INVENTORY_DIR}/generate_inventory.py"

echo "Inventory успешно сгенерирован: ${INVENTORY_DIR}/hosts"
