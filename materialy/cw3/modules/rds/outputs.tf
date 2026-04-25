output "db_endpoint" {
  description = "Endpoint połączenia z bazą danych"
  value       = aws_db_instance.this.endpoint
}

output "db_name" {
  description = "Nazwa bazy danych"
  value       = aws_db_instance.this.db_name
}

output "db_port" {
  description = "Port bazy danych"
  value       = aws_db_instance.this.port
}

output "security_group_id" {
  description = "ID Security Group RDS"
  value       = aws_security_group.rds.id
}
