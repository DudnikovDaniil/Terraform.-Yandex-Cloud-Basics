# Переменные для облака
variable "cloud_id" {
  type        = string
  description = "https://cloud.yandex.ru/docs/resource-manager/operations/cloud/get-id"
}

variable "folder_id" {
  type        = string
  description = "https://cloud.yandex.ru/docs/resource-manager/operations/folder/get-id"
}

variable "default_zone" {
  type        = string
  default     = "ru-central1-a"
  description = "https://cloud.yandex.ru/docs/overview/concepts/geo-scope"
}

variable "default_cidr" {
  type        = list(string)
  default     = ["10.0.1.0/24"]
  description = "https://cloud.yandex.ru/docs/vpc/operations/subnet-create"
}

variable "vpc_name" {
  type        = string
  default     = "develop"
  description = "VPC network & subnet name"
}

variable "vms_ssh_public_root_key" {
  type        = string
  description = "Путь к публичной части SSH ключа"
}

variable "service_account_key_file" {
  type        = string
  description = "Путь к файлу ключа сервисного аккаунта"
}

# Переменные для зоны db ВМ
variable "vm_db_zone" {
  type        = string
  description = "Зона для db ВМ"
  default     = "ru-central1-b"
}

# Переменные для локальных имен
variable "vm_web_name" {
  type        = string
  default     = "netology-develop-platform-web"
}

variable "vm_db_name" {
  type        = string
  default     = "netology-develop-platform-db"
}

# Map переменная для ресурсов ВМ
variable "vms_resources" {
  type = map(object({
    cores         = number
    memory        = number
    core_fraction = number
    hdd_size      = number
    hdd_type      = string
  }))
  description = "Ресурсы для ВМ"
}

# Map переменная для метаданных
variable "metadata" {
  type        = map(string)
  description = "Метаданные для ВМ"
  default = {
    serial-port-enable = 1
  }
}

variable "test" {
  type = list(map(list(string)))
  description = "Тестовая переменная для задания 8*"
  default = []
}
