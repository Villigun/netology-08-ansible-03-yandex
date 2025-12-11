resource "yandex_vpc_network" "default" {
  name = "my-network"
}

resource "yandex_vpc_subnet" "default" {
  name           = "my-subnet"
  zone           = var.default_zone
  network_id     = yandex_vpc_network.default.id
  v4_cidr_blocks = ["10.1.0.0/24"]
}

resource "yandex_compute_instance" "vm" {
  for_each = {
    chouse = "chouse"
    lhouse = "lhouse"
    vector = "vector"
  }

  name        = each.key
  platform_id = "standard-v1"

  resources {
    cores         = 2
    memory        = 2
    core_fraction = 20
  }

  scheduling_policy {
    preemptible = true
  }

  boot_disk {
    initialize_params {
      image_id = var.image_id
      type     = "network-hdd"
      size     = 10
    }
  }

  network_interface {
    subnet_id = yandex_vpc_subnet.default.id
    nat       = true   # Публичный IP для Ansible
  }

  metadata = {
    ssh-keys = "ubuntu:${file(var.ssh_public_key)}"
  }
}

### АХТУНГ! НЕ РАБОТАЕТ! По тому что outputs еще не заполнен на момент выполнения скрипта ###
### Надо после terraform apply запускать отдельно скрипт генерации inventory файла командой bash scripts/generate_inventory.sh из директории terraform###
### Запускаем скрипт по формированию ansible inventory файла ###
# resource "null_resource" "generate_inventory" {
#   # Чтобы перезапуск происходил при каждом изменении IP
#   triggers = {
#     vm_public_ips = jsonencode(yandex_compute_instance.vm)
#   }

#   provisioner "local-exec" {
#     command = "bash ${path.module}/scripts/generate_inventory.sh"
#   }

#   depends_on = [
#     yandex_compute_instance.vm
#   ]
# }
