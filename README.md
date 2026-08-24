# IaC CI/CD - Terraform

Projeto simples desenvolvido para praticar os fundamentos de **Infrastructure as Code (IaC)** utilizando **Terraform**, **GitHub** e **GitHub Actions**.

O objetivo principal deste laboratório é entender como integrar Terraform a uma pipeline de CI, permitindo validar o código e visualizar o plano de execução antes de aplicar qualquer alteração.

---

## 🎯 Objetivo

Automatizar a validação de código Terraform sempre que uma **Pull Request** for aberta para a branch `main`.

A pipeline executa:

```text
terraform fmt -check
        ↓
terraform init
        ↓
terraform validate
        ↓
terraform plan

Dessa forma, é possível identificar problemas no código e analisar as mudanças planejadas antes de executar um:

terraform apply
🏗️ Fluxo do Projeto
                    ┌──────────────────────┐
                    │   Developer / User   │
                    └──────────┬───────────┘
                               │
                        Creates a Branch
                               │
                               ▼
                  feature/first-pipeline
                               │
                               │ Push
                               ▼
                    ┌──────────────────────┐
                    │      GitHub          │
                    └──────────┬───────────┘
                               │
                        Pull Request
                               │
                               ▼
                    ┌──────────────────────┐
                    │   GitHub Actions     │
                    └──────────┬───────────┘
                               │
                               ▼
                     Terraform fmt -check
                               │
                               ▼
                         Terraform init
                               │
                               ▼
                       Terraform validate
                               │
                               ▼
                         Terraform plan
                               │
                               ▼
                    ┌──────────────────────┐
                    │  Review the changes  │
                    │ before terraform     │
                    │ apply                │
                    └──────────────────────┘
📂 Estrutura do Projeto
mini-iac-cicd/
│
├── .github/
│   └── workflows/
│       └── terraform.yml
│
├── main.tf
├── versions.tf
├── .terraform.lock.hcl
├── .gitignore
└── README.md

Principais arquivos
Arquivo	Descrição
main.tf	Define os recursos Terraform do projeto
versions.tf	Define a versão do Terraform e os providers utilizados
.terraform.lock.hcl	Registra as versões dos providers utilizadas
.github/workflows/terraform.yml	Define a pipeline do GitHub Actions
.gitignore	Impede o versionamento de arquivos temporários e state files
README.md	Documentação do projeto

⚙️ Tecnologias Utilizadas
Terraform
Git
GitHub
GitHub Actions
HashiCorp Random Provider
🧱 Recurso Terraform

Para manter o laboratório simples e sem custos, o projeto utiliza o provider random.

resource "random_pet" "project_name" {
  length    = 2
  separator = "-"
}

output "project_name" {
  value = random_pet.project_name.id
}

O Terraform pode gerar um nome aleatório como:

happy-lion

ou:

blue-panda

Esse recurso permite praticar o ciclo completo do Terraform sem a necessidade de provisionar infraestrutura em um provedor cloud.

🔄 Pipeline de CI

O workflow está localizado em:

.github/workflows/terraform.yml

A pipeline é acionada quando uma Pull Request é aberta para a branch main.

on:
  pull_request:
    branches:
      - main
Etapas executadas
1️⃣ Checkout

Baixa o código do repositório para o runner do GitHub Actions.

- name: Checkout
  uses: actions/checkout@v4
2️⃣ Setup Terraform

Prepara o Terraform no ambiente onde a pipeline será executada.

- name: Setup Terraform
  uses: hashicorp/setup-terraform@v3
3️⃣ Terraform Format Check

Verifica se os arquivos Terraform estão corretamente formatados.

terraform fmt -check
4️⃣ Terraform Init

Inicializa o projeto e baixa os providers necessários.

terraform init
5️⃣ Terraform Validate

Valida se a configuração Terraform está correta.

terraform validate
6️⃣ Terraform Plan

Gera o plano de execução e mostra quais alterações seriam realizadas.

terraform plan

Exemplo de resultado:

Plan: 1 to add, 0 to change, 0 to destroy.

⚠️ Nenhuma alteração é aplicada durante essa etapa.

O objetivo é permitir a análise das mudanças antes de executar:

terraform apply


🔍 Por que o terraform plan é importante?

O principal aprendizado deste laboratório foi entender a integração entre Terraform e GitHub Actions.

Em vez de executar manualmente:

terraform init
        ↓
terraform validate
        ↓
terraform plan

O processo acontece automaticamente quando uma Pull Request é criada:

Pull Request
      ↓
GitHub Actions
      ↓
Terraform Validation
      ↓
Terraform Plan
      ↓
Review planned changes

Isso permite verificar antecipadamente:

Quais recursos serão criados
Quais recursos serão alterados
Quais recursos serão destruídos
Se o código Terraform está válido
Se a formatação segue o padrão esperado


💻 Executando Localmente

Clone o repositório:

git clone https://github.com/jairowmd/mini-iac-cicd.git

Entre no diretório:

cd mini-iac-cicd

Inicialize o Terraform:

terraform init

Verifique a formatação:

terraform fmt -check

Valide a configuração:

terraform validate

Visualize o plano:

terraform plan

Para aplicar:

terraform apply


🔀 Workflow com Git

O fluxo utilizado no laboratório foi:

main
 │
 └── feature/first-pipeline
           │
           ▼
      Make changes
           │
           ▼
        git add
           │
           ▼
       git commit
           │
           ▼
        git push
           │
           ▼
      Pull Request
           │
           ▼
     GitHub Actions CI
           │
           ▼
   fmt + init + validate + plan
           │
           ▼
       Review result
           │
           ▼
         Merge


📚 Principais Aprendizados

Durante este projeto foram praticados conceitos de:

Infrastructure as Code (IaC)
Terraform
Terraform Providers
terraform init
terraform fmt
terraform validate
terraform plan
Git
Git Branches
Git Commit
Git Push
Pull Requests
GitHub Actions
CI aplicado à infraestrutura
Automação de validações
Análise de mudanças antes do terraform apply

🧠 Conceito Principal

Infrastructure as Code não é apenas criar infraestrutura com código.

Também envolve versionamento, validação, automação e controle das mudanças realizadas na infraestrutura.

Neste laboratório, o GitHub Actions foi utilizado para executar automaticamente as validações e gerar o Terraform Plan antes que qualquer alteração fosse aplicada.

Code
 ↓
Version Control
 ↓
Pull Request
 ↓
Automated Validation
 ↓
Terraform Plan
 ↓
Review
 ↓
Apply


🚀 Possíveis Próximas Evoluções

Este projeto pode ser evoluído futuramente com:

 Execução automática do terraform apply
 Separação entre ambientes dev e prod
 Arquivos .tfvars
 Aprovação manual antes do apply
 GitHub Environments
 TFLint
 Terraform Remote Backend
 Armazenamento do Terraform Plan
 Integração com AWS
 Autenticação segura utilizando OIDC

 
👨‍💻 Autor

Jairo Wesley Martins Domingues

Estudante de DevOps & Cloud Architecture e profissional com experiência em infraestrutura, backup e ambientes cloud.

GitHub: https://github.com/jairowmd