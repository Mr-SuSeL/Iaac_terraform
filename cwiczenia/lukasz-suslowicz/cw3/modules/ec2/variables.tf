variable "name_prefix" {
  description = "Prefix nazwy dla wszystkich zasobów"
  type        = string
}

variable "environment" {
  description = "Środowisko: dev lub prod"
  type        = string
}

variable "instance_type" {
  description = "Typ instancji EC2 (np. t3.micro, t3.small)"
  type        = string
  default     = "t3.micro"
}

variable "ami_id" {
  description = "ID obrazu AMI (Amazon Linux 2023)"
  type        = string
}

variable "subnet_id" {
  description = "ID subnetu w którym uruchomić instancję"
  type        = string
}

variable "vpc_id" {
  description = "ID VPC"
  type        = string
}

variable "allowed_ssh_cidr" {
  description = "CIDR dozwolony do SSH (np. Twój IP/32)"
  type        = string
  default     = "0.0.0.0/0"
}

# --- NOWA ZMIENNA (Zadanie samodzielne) ---
variable "enable_public_ip" {
  description = "Decyduje, czy instancja ma otrzymac publiczny adres IP (true/false)"
  type        = bool
  default     = true
}

variable "tags" {
  description = "Dodatkowe tagi"
  type        = map(string)
  default     = {}
}