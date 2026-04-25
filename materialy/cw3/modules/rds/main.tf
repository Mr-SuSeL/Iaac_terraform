locals {
  tags = merge(
    {
      ManagedBy   = "Terraform"
      Environment = var.environment
      Module      = "rds"
    },
    var.tags
  )
}

# Security Group dla RDS
# Kluczowa reguła: tylko EC2 może łączyć się z bazą danych (port 5432)
# Nikt z internetu nie ma bezpośredniego dostępu do bazy!
resource "aws_security_group" "rds" {
  name        = "${var.name_prefix}-rds-sg"
  description = "RDS Security Group for ${var.name_prefix}"
  vpc_id      = var.vpc_id

  # PostgreSQL – tylko z Security Group EC2
  ingress {
    description     = "PostgreSQL tylko z EC2"
    from_port       = 5432
    to_port         = 5432
    protocol        = "tcp"
    security_groups = [var.ec2_security_group_id]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = merge(local.tags, { Name = "${var.name_prefix}-rds-sg" })
}

# Subnet Group – RDS musi wiedzieć w których subnetach może działać
# Wymaga minimum 2 subnetów w różnych AZ
resource "aws_db_subnet_group" "this" {
  name        = "${var.name_prefix}-subnet-group"
  description = "Subnet group for RDS ${var.name_prefix}"
  subnet_ids  = var.subnet_ids

  tags = merge(local.tags, { Name = "${var.name_prefix}-subnet-group" })
}

# Parameter Group – konfiguracja silnika bazy danych
resource "aws_db_parameter_group" "this" {
  name        = "${var.name_prefix}-pg"
  family      = "postgres15"
  description = "Parameter group for ${var.name_prefix}"

  parameter {
    name  = "log_connections"
    value = "1"
  }

  tags = local.tags
}

# Instancja RDS PostgreSQL
resource "aws_db_instance" "this" {
  identifier = "${var.name_prefix}-db"

  engine         = "postgres"
  engine_version = "15"
  instance_class = var.instance_class

  db_name  = var.db_name
  username = var.db_username
  password = var.db_password

  allocated_storage = var.allocated_storage
  storage_type      = "gp3"
  storage_encrypted = true

  db_subnet_group_name   = aws_db_subnet_group.this.name
  parameter_group_name   = aws_db_parameter_group.this.name
  vpc_security_group_ids = [aws_security_group.rds.id]

  multi_az            = var.multi_az
  publicly_accessible = false  # RDS nigdy nie jest publiczne!

  deletion_protection = var.deletion_protection
  skip_final_snapshot = true   # Na potrzeby ćwiczeń – na prod ustaw false

  backup_retention_period = var.environment == "prod" ? 7 : 1

  tags = merge(local.tags, { Name = "${var.name_prefix}-db" })
}
