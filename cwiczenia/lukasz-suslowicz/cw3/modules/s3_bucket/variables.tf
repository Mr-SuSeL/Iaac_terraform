variable "bucket_name" {
  description = "Nazwa bucketu S3"
  type        = string

  validation {
    condition     = can(regex("^[a-z0-9-]+$", var.bucket_name))
    error_message = "Tylko małe litery, cyfry i myślniki."
  }
}

variable "environment" {
  description = "Środowisko: dev, staging lub prod"
  type        = string
}

variable "enable_versioning" {
  description = "Czy włączyć wersjonowanie"
  type        = bool
  default     = false
}

variable "tags" {
  description = "Dodatkowe tagi dla zasobów"
  type        = map(string)
  default     = {}
}
