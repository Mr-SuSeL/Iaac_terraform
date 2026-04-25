output "server_public_ip" {
  description = "Publiczny IP serwera – otwórz w przeglądarce!"
  value       = module.ec2.public_ip
}

output "server_public_dns" {
  description = "Publiczna nazwa DNS serwera"
  value       = module.ec2.public_dns
}

output "db_endpoint" {
  description = "Endpoint bazy danych (używaj w aplikacji)"
  value       = module.rds.db_endpoint
}

output "db_connection_info" {
  description = "Informacje do połączenia z bazą"
  value = {
    host = module.rds.db_endpoint
    port = module.rds.db_port
    name = module.rds.db_name
  }
}
