terraform {
  backend "s3" {
    bucket       = "wsb-nlu-terraform-state"
    key          = "students/lukasz-suslowicz/prod/terraform.tfstate" # TWOJA ścieżka
    region       = "eu-central-1"
    encrypt      = true
    use_lockfile = true # Włącza natywną blokadę S3 (zastępuje DynamoDB)
  }
}