locals {
  name_prefix = "wsb-${var.student_name}-${var.environment}"
}

# ── Data sources ───────────────────────────────────────────────────────────────
data "aws_vpc" "main" {
  filter {
    name   = "tag:Name"
    values = ["devops-vpc"]
  }
}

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

  name_prefix      = local.name_prefix
  environment      = var.environment
  instance_type    = "t3.small"
  ami_id           = data.aws_ami.amazon_linux.id
  subnet_id        = data.aws_subnets.env.ids[0]
  vpc_id           = data.aws_vpc.main.id
  enable_public_ip = true # Twoje zadanie samodzielne!

  tags = { Student = var.student_name }
}

# ── Moduł RDS ─────────────────────────────────────────────────────────────────
module "rds" {
  source = "../../modules/rds"

  name_prefix    = local.name_prefix
  environment    = var.environment
  instance_class = "db.t3.small"
  db_password    = var.db_password

  vpc_id                = data.aws_vpc.main.id
  subnet_ids            = data.aws_subnets.env.ids
  ec2_security_group_id = module.ec2.security_group_id

  multi_az            = true
  deletion_protection = true
  allocated_storage   = 100

  tags = { Student = var.student_name }
}