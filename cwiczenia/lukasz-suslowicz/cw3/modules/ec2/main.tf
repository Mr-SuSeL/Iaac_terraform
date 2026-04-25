locals {
  tags = merge(
    {
      ManagedBy   = "Terraform"
      Environment = var.environment
      Module      = "ec2"
    },
    var.tags
  )
}

# ── Security Group dla EC2 ───────────────────────────────────────────────────
# Reguły: HTTP (80) z internetu, SSH (22) z podanego CIDR, cały ruch wychodzący
resource "aws_security_group" "ec2" {
  name        = "${var.name_prefix}-ec2-sg"
  description = "EC2 Security Group for ${var.name_prefix}"
  vpc_id      = var.vpc_id

  # HTTP – dostęp z internetu
  ingress {
    description = "HTTP from internet"
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  # SSH – dostęp administracyjny
  ingress {
    description = "SSH access"
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = [var.allowed_ssh_cidr]
  }

  # Cały ruch wychodzący dozwolony
  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = merge(local.tags, { Name = "${var.name_prefix}-ec2-sg" })
}

# ── Instancja EC2 ────────────────────────────────────────────────────────────
resource "aws_instance" "this" {
  ami           = var.ami_id
  instance_type = var.instance_type
  subnet_id     = var.subnet_id

  # --- DODANO W RAMACH ZADANIA SAMODZIELNEGO ---
  # To ustawienie pobiera wartość (true/false) z modułu nadrzędnego (dev/prod)
  associate_public_ip_address = var.enable_public_ip

  vpc_security_group_ids = [aws_security_group.ec2.id]

  # user_data – skrypt uruchamiany przy starcie instancji
  # Instaluje Nginx i tworzy prostą stronę z informacją o środowisku
  user_data = base64encode(<<-EOF
    #!/bin/bash
    dnf update -y
    dnf install -y nginx
    systemctl enable nginx
    systemctl start nginx
    echo "<h1>WSB-NLU Terraform Demo</h1><p>Srodowisko: ${var.environment}</p><p>Instancja: ${var.instance_type}</p>" > /usr/share/nginx/html/index.html
  EOF
  )

  tags = merge(local.tags, { Name = "${var.name_prefix}-server" })
}