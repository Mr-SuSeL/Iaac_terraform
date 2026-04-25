variable "name_prefix" {
  description = "Prefix nazwy dla wszystkich zasobów"
  type        = string
}

variable "environment" {
  description = "Środowisko: dev lub prod"
  type        = string
}

variable "instance_class" {
  description = "Klasa instancji RDS (np. db.t3.micro)"
  type        = string
  default     = "db.t3.micro"
}

variable "db_name" {
  description = "Nazwa bazy danych"
  type        = string
  default     = "appdb"
}

variable "db_username" {
  description = "Nazwa użytkownika bazy danych"
  type        = string
  default     = "dbadmin"
}

variable "db_password" {
  description = "Hasło do bazy danych"
  type        = string
  sensitive   = true  # Terraform ukrywa tę wartość w logach
}

variable "vpc_id" {
  description = "ID VPC"
  type        = string
}

variable "subnet_ids" {
  description = "Lista ID subnetów dla RDS subnet group (minimum 2 AZ)"
  type        = list(string)
}

variable "ec2_security_group_id" {
  description = "ID Security Group EC2 – tylko EC2 może łączyć się z RDS"
  type        = string
}

variable "multi_az" {
  description = "Czy włączyć Multi-AZ (wysoka dostępność)"
  type        = bool
  default     = false
}

variable "deletion_protection" {
  description = "Czy włączyć ochronę przed przypadkowym usunięciem"
  type        = bool
  default     = false
}

variable "allocated_storage" {
  description = "Rozmiar dysku w GB"
  type        = number
  default     = 20
}

variable "tags" {
  description = "Dodatkowe tagi"
  type        = map(string)
  default     = {}
}
