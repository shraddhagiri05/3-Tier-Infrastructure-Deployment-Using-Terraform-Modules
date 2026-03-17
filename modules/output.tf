output "ansible_public_ip" {
  description = "Public IP of Ansible control node"
  value       = module.ansible.public_ip
}

output "web_public_ip" {
  description = "Public IP of Web server"
  value       = module.web.public_ip
}

output "app_private_ip" {
  description = "Private IP of App server"
  value       = module.app.private_ip
}

output "rds_endpoint" {
  description = "RDS database endpoint"
  value       = module.rds.db_endpoint
}