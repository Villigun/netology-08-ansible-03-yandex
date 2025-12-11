variable "token" {
  type = string
  sensitive = true
}
variable "cloud_id" {
  type = string
}
variable "folder_id" {
  type = string
}
variable "default_zone" {
  type = string
}
variable "ssh_public_key" {
  type = string
}
variable "image_id" {
  default = "fd8nvsua0sq94uqoep04" # Ubuntu 20.04 LTS
}

