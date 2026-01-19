variable "aws_region" {
  description = "Região AWS"
  type        = string
  default     = "us-east-2"
  
  validation {
    condition     = can(regex("^[a-z]{2}-[a-z]+-\\d{1}$", var.aws_region))
    error_message = "A região AWS deve estar em um formato válido (ex: us-east-2)."
  }
}

variable "instance_type" {
  description = "Tipo de instância EC2"
  type        = string
  default     = "t3.micro"
  
  validation {
    condition     = can(regex("^t[0-9]{1}\\.", var.instance_type)) || can(regex("^m[0-9]{1}\\.", var.instance_type))
    error_message = "O tipo de instância deve ser t ou m (ex: t3.micro, m5.large)."
  }
}

variable "key_name" {
  description = "Nome da chave SSH"
  type        = string
  
  validation {
    condition     = length(var.key_name) > 0
    error_message = "O nome da chave SSH não pode estar vazio."
  }
}

variable "instance_name" {
  description = "Nome da instância"
  type        = string
  default     = "web-server"
  
  validation {
    condition     = length(var.instance_name) > 0 && length(var.instance_name) <= 63
    error_message = "O nome da instância deve ter entre 1 e 63 caracteres."
  }
}

variable "app_port" {
  description = "Porta da aplicação web"
  type        = number
  default     = 8080
  
  validation {
    condition     = var.app_port > 1024 && var.app_port < 65535
    error_message = "A porta deve estar entre 1025 e 65534."
  }
}

variable "environment" {
  description = "Ambiente de deployment"
  type        = string
  default     = "development"
  
  validation {
    condition     = contains(["development", "staging", "production"], var.environment)
    error_message = "O ambiente deve ser: development, staging ou production."
  }
}

variable "enable_monitoring" {
  description = "Ativar CloudWatch monitoring"
  type        = bool
  default     = false
}
