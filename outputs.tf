output "instance_public_ip" {
  description = "IP público da instância EC2"
  value       = aws_instance.app_server.public_ip
}

output "instance_private_ip" {
  description = "IP privado da instância EC2"
  value       = aws_instance.app_server.private_ip
}

output "instance_id" {
  description = "ID único da instância EC2"
  value       = aws_instance.app_server.id
}

output "instance_arn" {
  description = "ARN da instância EC2"
  value       = aws_instance.app_server.arn
}

output "security_group_id" {
  description = "ID do Security Group"
  value       = aws_security_group.app.id
}

output "app_url" {
  description = "URL da aplicação web"
  value       = "http://${aws_instance.app_server.public_ip}:${var.app_port}"
}

output "ssh_command" {
  description = "Comando SSH para conectar na instância"
  value       = "ssh -i <path-to-key> ubuntu@${aws_instance.app_server.public_ip}"
}

output "ansible_inventory_host" {
  description = "Host para adicionar no inventário Ansible"
  value       = aws_instance.app_server.public_ip
}
