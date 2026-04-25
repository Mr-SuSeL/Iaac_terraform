output "instance_id" {
  description = "ID instancji EC2"
  value       = aws_instance.this.id
}

output "public_ip" {
  description = "Publiczny adres IP instancji"
  value       = aws_instance.this.public_ip
}

output "public_dns" {
  description = "Publiczna nazwa DNS instancji"
  value       = aws_instance.this.public_dns
}

output "security_group_id" {
  description = "ID Security Group EC2 – potrzebne dla modułu RDS"
  value       = aws_security_group.ec2.id
}
