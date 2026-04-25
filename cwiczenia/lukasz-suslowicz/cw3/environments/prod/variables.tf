variable "aws_region" {
  type    = string
  default = "eu-central-1"
}

variable "student_name" {
  description = "Twoje imię-nazwisko (małe litery, myślnik) – musi zgadzać się z tagiem Student na subnetach"
  type        = string
}

variable "environment" {
  type    = string
  default = "prod"
}

variable "db_password" {
  description = "Hasło do bazy danych – min. 8 znaków"
  type        = string
  sensitive   = true
}
