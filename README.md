# GKE-кластер на Terraform

Кластер создаётся модулем [tf-google-gke-cluster](https://github.com/ArtemKuliniak/tf-google-gke-cluster): зона `us-central1-c`, 2 ноды `e2-medium`. State хранится в Google Cloud Storage.

## Запуск

Бакет для state должен существовать заранее; его имя указано в блоке `backend` в `terraform/main.tf`.

```bash
cd terraform
cp vars.tfvars.example vars.tfvars   # указать свой GOOGLE_PROJECT
terraform init
terraform validate
terraform plan -var-file=vars.tfvars
terraform apply -var-file=vars.tfvars
terraform destroy -var-file=vars.tfvars
```

## Стоимость (Infracost)

| Статья | В месяц |
|---|---|
| Управление кластером | $73.00 |
| 2 ноды e2-medium | $48.92 |
| Диски pd-standard, 200 ГБ | $8.00 |
| **Итого** | **$129.92** |

## Проверка

После `apply` обе ноды в статусе `Ready`:

```
NAME                          STATUS   ROLES    AGE     VERSION
gke-main-main-014ec676-8z8x   Ready    <none>   2m20s   v1.36.6-gke.1146000
gke-main-main-014ec676-wj02   Ready    <none>   2m26s   v1.36.6-gke.1146000
```

## Защита state

- бакет с Public access prevention, Uniform access и версионированием;
- `*.tfstate`, `*.tfvars` и `.terraform/` исключены из репозитория.

## Защита от удаления

`terraform destroy` сначала не удалял кластер: провайдер Google по умолчанию включает `deletion_protection`. В модуле она отключена ([PR #2](https://github.com/ArtemKuliniak/tf-google-gke-cluster/pull/2)), так как кластер учебный.