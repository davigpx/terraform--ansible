# 🚀 Infraestrutura as Código (IaC) - Terraform + Ansible

Automação completa para provisionar e configurar instâncias EC2 na AWS usando Terraform e Ansible.

## 📋 Índice

- [Recursos](#recursos)
- [Pré-requisitos](#pré-requisitos)
- [Estrutura do Projeto](#estrutura-do-projeto)
- [Instalação e Uso](#instalação-e-uso)
- [Variáveis](#variáveis)
- [Outputs](#outputs)
- [Estrutura Melhorada](#estrutura-melhorada)
- [Segurança](#segurança)
- [Troubleshooting](#troubleshooting)
- [Comandos Úteis](#-comandos-úteis)
- [Referências](#-referências)

---

## 🎯 Recursos

### Terraform
- ✅ **Provisioning automático** de instâncias EC2
- ✅ **AMI Ubuntu dinâmica** (sempre a versão mais recente)
- ✅ **Security Group** com regras HTTP, SSH e egresso
- ✅ **Validações** em todas as variáveis
- ✅ **Tags automáticas** com ambiente, projeto e timestamps
- ✅ **Segurança aprimorada**:
  - IMDSv2 obrigatório
  - Volume EBS criptografado
  - Créditos CPU ilimitados

### Ansible
- ✅ **Instalação de dependências** (busybox)
- ✅ **Criação de servidor web** HTML5 estruturado
- ✅ **Validações de status** do servidor
- ✅ **Tratamento de erros** automático
- ✅ **Logs estruturados** de execução

---

## 📦 Pré-requisitos

### Software Requerido
```bash
# Terraform >= 1.2.0
terraform version

# AWS CLI
aws --version

# Ansible >= 2.9
ansible --version

# SSH (para conexões)
ssh -V
```

### Credenciais AWS
Configure suas credenciais AWS:
```bash
aws configure --profile default
```

### Chave SSH
Certifique-se de ter a chave SSH criada:
```bash
ls -l iac-davi.pem
chmod 600 iac-davi.pem
```

---

## 📁 Estrutura do Projeto

```
IaC 2.0/
├── main.tf                 # Recursos principais (EC2, Security Group, AMI)
├── variables.tf            # Variáveis com validações
├── outputs.tf              # Outputs (IPs, URLs, commands)
├── terraform.tfstate       # Estado da infraestrutura (auto-gerado)
├── terraform.tfstate.backup # Backup do estado (auto-gerado)
├── terraform.tfvars.example # Exemplo de customizações
├── playbook.yml            # Tarefas Ansible para configuração
├── hosts.yml               # Inventário Ansible (IP dinâmico)
└── README.md               # Este arquivo
```

---

## 🚀 Instalação e Uso

### 1️⃣ Preparar Variáveis (Opcional)
```bash
# Copiar arquivo de exemplo
cp terraform.tfvars.example terraform.tfvars

# Editar com seus valores
nano terraform.tfvars
```

**Variáveis disponíveis:**
- `aws_region` - Região AWS (default: us-east-2)
- `instance_type` - Tipo de instância (default: t3.micro)
- `key_name` - Nome da chave SSH (obrigatório)
- `instance_name` - Nome da instância (default: web-server)
- `app_port` - Porta da aplicação (default: 8080)
- `environment` - Ambiente (development/staging/production)
- `enable_monitoring` - Habilitar CloudWatch (default: false)

### 2️⃣ Inicializar Terraform
```bash
terraform init
```

### 3️⃣ Validar Configuração
```bash
terraform validate
terraform plan
```

### 4️⃣ Aplicar Infraestrutura
```bash
terraform apply
```

Terraform solicitará confirmação. Digite `yes` para prosseguir.

**Outputs gerados:**
```
instance_public_ip = "18.219.114.28"
instance_id = "i-0123456789abcdef0"
app_url = "http://18.219.114.28:8080"
ansible_inventory_host = "18.219.114.28"
```

### 5️⃣ Atualizar Inventário Ansible
```bash
# Copiar IP público para hosts.yml
# [terraform-ansible]
# 18.219.114.28
```

Ou usar o output do Terraform diretamente:
```bash
terraform output -raw ansible_inventory_host >> hosts.yml
```

### 6️⃣ Executar Playbook Ansible
```bash
ansible-playbook playbook.yml \
  -u ubuntu \
  --private-key iac-davi.pem \
  -i hosts.yml
```

### 7️⃣ Verificar Resultado
```bash
# Acessar servidor web
curl http://$(terraform output -raw instance_public_ip):8080/index.html

# Ou via navegador
# http://18.219.114.28:8080/
```

### 🔄 Destruir Infraestrutura
```bash
terraform destroy
```

---

## 🔧 Variáveis

| Variável | Tipo | Default | Descrição |
|----------|------|---------|-----------|
| `aws_region` | string | us-east-2 | Região AWS |
| `instance_type` | string | t3.micro | Tipo de instância EC2 |
| `key_name` | string | - | Nome da chave SSH **(obrigatório)** |
| `instance_name` | string | web-server | Nome da instância |
| `app_port` | number | 8080 | Porta da aplicação web |
| `environment` | string | development | Ambiente de deployment |
| `enable_monitoring` | bool | false | Habilitar CloudWatch |

### Validações Automáticas
Todas as variáveis possuem validações:
- ✅ Região em formato válido
- ✅ Tipo de instância (t ou m)
- ✅ Chave SSH não vazia
- ✅ Nome com 1-63 caracteres
- ✅ Porta entre 1025-65534
- ✅ Ambiente em lista pré-definida

---

## 📊 Outputs

| Output | Descrição |
|--------|-----------|
| `instance_public_ip` | IP público da instância EC2 |
| `instance_private_ip` | IP privado da instância EC2 |
| `instance_id` | ID único da instância |
| `instance_arn` | ARN da instância |
| `security_group_id` | ID do Security Group |
| `app_url` | URL completa da aplicação |
| `ssh_command` | Comando SSH pronto para usar |
| `ansible_inventory_host` | IP para inventário Ansible |

### Acessar Outputs
```bash
# Listar todos
terraform output

# Output específico
terraform output instance_public_ip

# Em formato raw
terraform output -raw app_url
```

---

## ✨ Estrutura Melhorada

### Terraform (variables.tf)
- ✅ Validações em todas as variáveis
- ✅ Variável `environment` para diferentes stages
- ✅ Variável `enable_monitoring` para CloudWatch
- ✅ Chave SSH obrigatória (sem default inseguro)

### Terraform (main.tf)
- ✅ Provider com `default_tags` automáticas
- ✅ Ubuntu 22.04 Jammy (versão recente)
- ✅ Security Group com regras separadas (melhor para CI/CD)
- ✅ Instância com segurança aprimorada:
  - IMDSv2 obrigatório
  - Volume EBS criptografado
  - Créditos CPU unlimited
  - Monitoramento opcional
- ✅ Dependências explícitas

### Terraform (outputs.tf)
- ✅ Outputs adicionais (ARN, Security Group)
- ✅ Comando SSH pronto para usar
- ✅ IP para inventário Ansible
- ✅ Descrições detalhadas

### Ansible (playbook.yml)
- ✅ YAML estruturado com `---`
- ✅ Variáveis centralizadas
- ✅ HTML5 com estilos CSS
- ✅ Validações de status do servidor
- ✅ Verificação HTTP de sucesso
- ✅ Logs estruturados
- ✅ Tratamento de erros

---

## 🔒 Segurança

### AWS
- IMDSv2 obrigatório para instance metadata
- Volume EBS criptografado
- Security Group com regras específicas
- Tags para rastreamento e custo

### SSH
- Chave privada com permissões restritas (600)
- Conexão apenas com autenticação de chave

### Terraform
- Estado armazenado localmente (considere S3 para produção)
- Validações de entrada em todas as variáveis
- Sem hardcoding de valores sensíveis

---

## 🔧 Troubleshooting

### Status Atual ✅
- ✅ Terraform funcionando corretamente
- ✅ Instâncias EC2 provisionadas com sucesso
- ✅ Playbook Ansible configurado e funcional
- ✅ Servidor web (busybox) respondendo na porta 8080

### Erro ao parar servidor anterior
**Problema**: `pkill: killing pid XXXX failed: Operation not permitted` ou `rc: -9`

**Solução aplicada**: Adicionado `become: yes` e `ignore_errors: yes` no playbook para:
- Executar com privilégios sudo
- Ignorar erros quando não há processo anterior
- Adicionar pausa entre kill e reinicialização

```yaml
- name: Parar servidor web anterior (se existir)
  shell: "pkill -9 -f 'busybox httpd' || true"
  become: yes
  ignore_errors: yes
  changed_when: false
```

### Erro: "AMI not found"
```bash
# Listar chaves SSH disponíveis
aws ec2 describe-key-pairs --region us-east-2

# Criar nova chave
aws ec2 create-key-pair --key-name iac-davi --region us-east-2
```

### Erro: "Permission denied (publickey)"
```bash
# Verificar permissões da chave
chmod 600 iac-davi.pem

# Testar conexão SSH
ssh -i iac-davi.pem ubuntu@<IP_PUBLICO>
```

### Playbook Ansible falha
```bash
# Testar conectividade
ansible -i hosts.yml -u ubuntu -m ping terraform-ansible

# Executar com verbose
ansible-playbook playbook.yml -vvv -u ubuntu --private-key iac-davi.pem -i hosts.yml
```

---

## �️ Comandos Úteis

### Terraform
```bash
# Validar sintaxe
terraform validate

# Formatar código
terraform fmt -recursive

# Visualizar plano de execução
terraform plan -out=tfplan

# Aplicar com arquivo de plano
terraform apply tfplan

# Destruir com auto-aprovação
terraform destroy -auto-approve

# Listar recursos provisionados
terraform state list

# Ver detalhes de um recurso
terraform state show aws_instance.app_server
```

### Ansible
```bash
# Testar conectividade com hosts
ansible -i hosts.yml -u ubuntu terraform-ansible -m ping

# Executar comando ad-hoc
ansible -i hosts.yml -u ubuntu terraform-ansible -m shell -a "uptime"

# Executar playbook em modo dry-run
ansible-playbook playbook.yml --check -u ubuntu --private-key iac-davi.pem -i hosts.yml

# Executar com debug verboso
ansible-playbook playbook.yml -vvv -u ubuntu --private-key iac-davi.pem -i hosts.yml
```

### AWS CLI
```bash
# Listar instâncias em execução
aws ec2 describe-instances --region us-east-2 --query 'Reservations[].Instances[].{ID:InstanceId,Type:InstanceType,IP:PublicIpAddress,State:State.Name}'

# Parar instância
aws ec2 stop-instances --instance-ids i-0123456789abcdef0 --region us-east-2

# Iniciar instância
aws ec2 start-instances --instance-ids i-0123456789abcdef0 --region us-east-2

# Terminar instância
aws ec2 terminate-instances --instance-ids i-0123456789abcdef0 --region us-east-2
```

### Acesso à Instância
```bash
# SSH simples
ssh -i iac-davi.pem ubuntu@<IP_PUBLICO>

# Acessar com X11 forwarding
ssh -X -i iac-davi.pem ubuntu@<IP_PUBLICO>

# Copiar arquivo do servidor
scp -i iac-davi.pem ubuntu@<IP_PUBLICO>:/path/file ./local/

# Copiar arquivo para servidor
scp -i iac-davi.pem ./local/file ubuntu@<IP_PUBLICO>:/path/
```

---

## �📚 Referências

- [Documentação Terraform AWS](https://registry.terraform.io/providers/hashicorp/aws/latest/docs)
- [Documentação Ansible](https://docs.ansible.com/)
- [AWS EC2 User Guide](https://docs.aws.amazon.com/ec2/)

---


## 📝 Licença

Este projeto está aberto para uso educacional.
