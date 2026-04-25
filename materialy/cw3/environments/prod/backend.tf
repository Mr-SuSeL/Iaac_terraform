terraform {
  backend "s3" {
    bucket       = "wsb-nlu-terraform-state"
    key          = "students/JAN-KOWALSKI/prod/terraform.tfstate"  # ZMIEŃ
    region       = "eu-central-1"
    encrypt      = true
    use_lockfile = true
  }
}
