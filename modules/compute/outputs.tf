output "web_server_public_ip" {
  description = "Public IP of the web server."
  value       = aws_instance.web.public_ip
}

output "app_server_private_ips" {
  description = "Private IPs of the app servers."
  value       = aws_instance.app[*].private_ip
}

output "db_server_private_ip" {
  description = "Private IP of the database server."
  value       = aws_instance.db.private_ip
}
