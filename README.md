# Домашнее задание «Основы Terraform. Yandex Cloud»

**Выполнил:** Дудников Даниил

---

##  Содержание

| **1** | Создание ВМ, SSH, curl, скриншоты | [Перейти](#задание-1) |
| **2** | Замена хардкода на переменные `vm_web_*` | [Перейти](#задание-2) |
| **3** | Вторая ВМ `netology-develop-platform-db` в зоне B | [Перейти](#задание-3) |
| **4** | Outputs: instance_name, external_ip, fqdn | [Перейти](#задание-4) |
| **5** | Локальные переменные (locals) для имён ВМ | [Перейти](#задание-5) |
| **6** | Map-переменная `vms_resources` | [Перейти](#задание-6) |
| **7*** | Terraform console: работа со списками и картами | [Перейти](#задание-7) |
| **8*** | Переменная `test` (list, map, list) | [Перейти](#задание-8) |

---

## Задание 1

### Создание ВМ

Была создана ВМ `netology-develop-platform-web` в зоне `ru-central1-a` со следующими параметрами:
- 2 vCPU, 2 GB RAM
- Прерываемая (preemptible)
- Публичный IP

**Скриншот ВМ в ЛК Яндекс Облака:**

![ВМ в консоли](screenshots/screenshot-01-web-vm-in-cloud-console.png)

### Подключение по SSH и проверка IP

```bash
ssh ubuntu@51.250.89.7
curl ifconfig.me
```

**Результат:**

![curl ifconfig.me](screenshots/screenshot-02-curl-ifconfig-me.png)

### Вопросы по заданию

**Зачем нужны параметры `preemptible = true` и `core_fraction = 5` в процессе обучения?**

- `preemptible = true` — ВМ дешевле в 3-4 раза (или бесплатно по гранту), но может быть остановлена в любой момент. Идеально для учебных задач, где не нужна 100% доступность.
- `core_fraction = 5` — ВМ получает гарантированно только 5% производительности vCPU. Экономит деньги, так как учебная нагрузка обычно низкая.

---

## Задание 2

Замена хардкод-значений на переменные с префиксом `vm_web_`.

**Проверка:** `terraform plan` не показывает изменений.

![terraform plan no changes](screenshots/screenshot-03-task2-no-changes.png)

**Ссылки на код:**
- [variables.tf](variables.tf) — объявление переменных
- [terraform.tfvars.example](terraform.tfvars.example) — пример значений переменных (реальный файл с секретами исключён через .gitignore)

---

## Задание 3

Создана вторая ВМ `netology-develop-platform-db` в зоне `ru-central1-b`.

**Результат:**

![две ВМ в облаке](screenshots/screenshot-04-task3-two-vms.png)

**Ссылки на код:**
- [main.tf](main.tf) — ресурсы ВМ
- [vms_platform.tf](vms_platform.tf) — переменные для ВМ

---

## Задание 4

Создан файл `outputs.tf` для вывода информации о ВМ.

```bash
terraform output
```

**Результат:**

![terraform output](screenshots/screenshot-05-task4-terraform-output.png)

**Ссылка на код:** [outputs.tf](outputs.tf)

---

## Задание 5

Создан файл `locals.tf` для генерации имён ВМ с указанием зоны.

**Новые имена ВМ:**
- `netology-develop-platform-web-ru-central1-a`
- `netology-develop-platform-db-ru-central1-b`

![имена ВМ с зонами](screenshots/screenshot-06-task5-locals-names.png)

**Ссылка на код:** [locals.tf](locals.tf)

---

## Задание 6

Создана map-переменная `vms_resources` для описания ресурсов обеих ВМ, а также переменная `metadata`.

**Проверка:** `terraform plan` не показывает изменений.

![terraform plan map variables](screenshots/screenshot-07-task6-map-variables.png)

**Ссылки на код:**
- [main.tf](main.tf) — использование map-переменных
- [variables.tf](variables.tf) — объявление `vms_resources` и `metadata`

---

## Задание 7*

### Terraform Console

Выполнены следующие команды в `terraform console`:

| Команда | Результат |
|---------|-----------|
| `local.test_list[1]` | `"staging"` |
| `length(local.test_list)` | `3` |
| `local.test_map.admin` | `"John"` |
| Сложное выражение | `"John is admin for production server based on OS ubuntu-20-04 with 10 vcpu, 40 ram and 4 virtual disks"` |

**Скриншот:**

![terraform console](screenshots/screenshot-08-task7-terraform-console.png)

**Ссылка на код:** [console.tf](console.tf)

---

## Задание 8*

### Дополнительная переменная test

```
var.test[0]["dev1"][0]
```

**Результат:** `"ssh -o 'StrictHostKeyChecking=no' ubuntu@62.84.124.117"`

**Скриншот:**

![terraform console test](screenshots/screenshot-09-task8-terraform-console-test.png)

**Ссылки на код:**
- [variables.tf](variables.tf) — объявление переменной `test`
- [terraform.tfvars.example](terraform.tfvars.example) — пример значения переменной (реальный файл с секретами исключён)

---

## Удаление ресурсов

Все ресурсы были удалены командой:

```bash
terraform destroy -auto-approve
```

---

##  Структура репозитория

terraform-yc/
├── main.tf                 # Основной код (VPC, подсети, ВМ)
├── variables.tf            # Объявление переменных
├── terraform.tfvars.example # Пример файла с переменными (без секретов)
├── outputs.tf              # Вывод IP и FQDN ВМ
├── locals.tf               # Локальные переменные для имен ВМ
├── console.tf              # Данные для terraform console
├── vms_platform.tf         # Переменные для ВМ
├── .gitignore              # Исключение секретов
├── screenshots/            # Папка со скриншотами (9 файлов)
└── README.md               # Этот файл

### Какие файлы НЕ попадают в git (через .gitignore)

- *.json - ключи сервисных аккаунтов
- *.tfvars - файлы с переменными (могут быть пароли)
- *.tfstate* - state-файлы Terraform
- .terraform/ - служебная папка
