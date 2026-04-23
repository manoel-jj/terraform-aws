# DreamSquad — 

> Infraestrutura como Código · AWS · DevOps

---

## Estrutura do Projeto

O projeto foi organizado utilizando módulos Terraform para separar responsabilidades e facilitar manutenção e reutilização.

**Estrutura de diretórios:**

```
terraform/
├── main.tf
├── variables.tf
├── outputs.tf
├── terraform.tfvars
└── modules/
    ├── frontend/
    ├── backend/
    └── scheduler/
```

Cada módulo possui uma responsabilidade específica:

| Módulo | Responsabilidade |
|---|---|
| `frontend` | Cria o bucket S3 e publica o site estático. |
| `backend` | Provisiona o cluster ECS Fargate, Load Balancer, Security Groups e Task Definition do container. |
| `scheduler` | Cria a função Lambda, regra do EventBridge e permissões necessárias para executar a rotina diária. |

---

## Requisitos

Para executar este projeto é necessário possuir:

- Terraform versão 1.5 ou superior
- AWS CLI instalado
- Conta AWS com permissões para criar recursos
- Credenciais AWS configuradas localmente

> **Nota:** Docker não é necessário para executar o projeto, pois o backend utiliza uma imagem pública de container, garantindo portabilidade e execução em qualquer conta AWS.



---

## Configuração da AWS

Antes de executar o Terraform, é necessário configurar as credenciais da AWS utilizando o AWS CLI. Execute o seguinte comando:

```bash
aws configure
```

Será solicitado:

- AWS Access Key ID
- AWS Secret Access Key
- Default region name
- Default output format

Importante: utilize a região us-east-1 como Default region name.
O projeto foi configurado considerando esta região e utilizar outra região pode causar erros durante a criação de alguns recursos.
---

## Como Executar o Projeto

### 1. Acesse a pasta do projeto Terraform

```bash
cd terraform
```

### 2. Inicialize o Terraform

Este comando baixa os providers necessários e prepara o ambiente para execução.

```bash
terraform init
```

### 3. Visualize o plano de execução

Este passo mostra todos os recursos que serão criados na AWS.

```bash
terraform plan
```

### 4. Execute o deploy da infraestrutura

```bash
terraform apply
```

Quando solicitado, confirme digitando `yes`. Após a execução, o Terraform criará automaticamente todos os recursos da infraestrutura.

---

## Outputs do Projeto

Após a criação da infraestrutura, o Terraform exibirá os seguintes outputs:

| Output | Descrição |
|---|---|
| `frontend_url` | URL do site hospedado no S3. |
| `backend_url` | Endpoint público do Application Load Balancer que expõe o container do backend. |

Esses endpoints permitem validar o funcionamento da aplicação.

---

## Testando os Serviços

### Frontend

Abra a URL retornada no output `frontend_url` em um navegador. A página exibirá uma interface simples contendo um botão **Testar Backend**, que envia uma requisição para o serviço backend.

### Backend

O backend pode ser acessado diretamente utilizando o endpoint retornado no output `backend_url`.

### Scheduler

A função Lambda é executada automaticamente todos os dias às **10:00 (UTC)** através do EventBridge. Também é possível testar manualmente a função Lambda pelo console da AWS.

Após cada execução, um novo arquivo é criado no bucket S3 contendo o timestamp da execução. Exemplo de arquivo criado:

```
2026-03-06_18-33-45.txt
```

O nome do arquivo representa exatamente a data e hora da execução da rotina.

---

## Destruir a Infraestrutura

Para remover todos os recursos criados pelo Terraform, execute:

```bash
terraform destroy
```

Confirme digitando `yes` quando solicitado. Todos os recursos provisionados na AWS serão removidos.

> ⚠️ **Atenção:** este comando é irreversível. Todos os dados armazenados nos buckets S3 e demais recursos serão permanentemente deletados.

---

## Tecnologias Utilizadas

| Categoria | Tecnologias |
|---|---|
| IaC & Orquestração | Terraform |
| Compute & Serverless | AWS ECS Fargate · AWS Lambda |
| Rede & Exposição | AWS Application Load Balancer · AWS EventBridge |
| Armazenamento | AWS S3 |
| Containerização | Docker (imagem pública) |
| Provedor Cloud | Amazon Web Services |

---

*Projeto desenvolvido como parte do processo seletivo técnico da DreamSquad.*
