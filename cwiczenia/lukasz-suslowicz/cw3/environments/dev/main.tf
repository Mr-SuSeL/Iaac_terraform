terraform {
  # Konfiguracja miejsca przechowywania stanu (Backend)
  backend "s3" {
    bucket  = "wsb-nlu-terraform-state"
    key     = "students/lukasz-suslowicz/dev/terraform.tfstate"
    region  = "eu-central-1"
    encrypt = true
    # Usunięto dynamodb_table, ponieważ zasób nie został odnaleziony na koncie
  }

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

locals {
  name_prefix = "wsb-${var.student_name}-${var.environment}"
}

# ── Data sources ───────────────────────────────────────────────────────────────

# Pobranie informacji o istniejącym VPC kursu
data "aws_vpc" "main" {
  filter {
    name   = "tag:Name"
    values = ["devops-vpc"]
  }
}

# Pobranie subnetów pasujących do środowiska (np. wsb-dev-a, wsb-dev-b)
data "aws_subnets" "env" {
  filter {
    name   = "vpc-id"
    values = [data.aws_vpc.main.id]
  }
  filter {
    name   = "tag:Environment"
    values = [var.environment]
  }
}

# Pobranie najnowszego obrazu systemu Amazon Linux 2023
data "aws_ami" "amazon_linux" {
  most_recent = true
  owners      = ["amazon"]
  filter {
    name   = "name"
    values = ["al2023-ami-*-x86_64"]
  }
}

# ── Moduł EC2 ─────────────────────────────────────────────────────────────────

module "ec2" {
  source = "../../modules/ec2"

  name_prefix   = local.name_prefix
  environment   = var.environment
  instance_type = "t3.micro"
  ami_id        = data.aws_ami.amazon_linux.id
  subnet_id     = data.aws_subnets.env.ids[0] 
  vpc_id        = data.aws_vpc.main.id

  # --- DODANO W RAMACH ZADANIA SAMODZIELNEGO ---
  enable_public_ip = true 

  tags = { Student = var.student_name }
}

# ── Moduł RDS ─────────────────────────────────────────────────────────────────

module "rds" {
  source = "../../modules/rds"

  name_prefix    = local.name_prefix
  environment    = var.environment
  instance_class = "db.t3.micro"
  db_password    = var.db_password

  vpc_id                = data.aws_vpc.main.id
  subnet_ids            = data.aws_subnets.env.ids
  ec2_security_group_id = module.ec2.security_group_id

  multi_az            = false
  deletion_protection = false
  allocated_storage   = 20

  tags = { Student = var.student_name }
}