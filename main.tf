terraform {
  required_version = ">= 1.3.0"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

provider "aws" {
  region = var.aws_region
  # Credentials are taken from environment variables or AWS config profile.
  # This project is mainly for demonstration; applying it is optional.
}

# Security group allowing SSH and HTTP
resource "aws_security_group" "demo_sg" {
  name        = "terraform-demo-sg"
  description = "Security group for Terraform EC2 demo"

  ingress {
    description = "Allow SSH"
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  ingress {
    description = "Allow HTTP"
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name = "terraform-demo-sg"
  }
}

# EC2 instance definition
resource "aws_instance" "demo_server" {
  ami                    = var.ami_id
  instance_type          = var.instance_type
  vpc_security_group_ids = [aws_security_group.demo_sg.id]
  key_name               = var.key_name

  tags = {
    Name = "terraform-ec2-demo"
    Env  = "dev"
  }
}
