
provider "aws" {
  region = "us-east-1"
}


resource "aws_s3_bucket" "terraform_lab" {
  bucket = var.bucket_name

  tags = {
    Name        = "Terraform Lab Bucket"
    Environment = var.environment
  }
}

resource "aws_s3_bucket_public_access_block" "terraform_lab" {
  bucket = aws_s3_bucket.terraform_lab.id

  block_public_acls       = true
  block_public_policy     = true
  ignore_public_acls      = true
  restrict_public_buckets = true
}

resource "aws_s3_bucket_server_side_encryption_configuration" "terraform_lab" {
  bucket = aws_s3_bucket.terraform_lab.id

  rule {
    apply_server_side_encryption_by_default {
      sse_algorithm = "AES256"
    }
  }
}


resource "aws_s3_bucket_versioning" "terraform_lab" {
  bucket = aws_s3_bucket.terraform_lab.id

  versioning_configuration {
    status = "Enabled"
  }
}

# VPC
resource "aws_vpc" "terraform_lab" {
  cidr_block           = "10.0.0.0/16"
  enable_dns_support   = true
  enable_dns_hostnames = true

  tags = {
    Name        = "Terraform Lab VPC"
    Environment = var.environment
  }
}

# Subnet
resource "aws_subnet" "terraform_lab" {
  vpc_id            = aws_vpc.terraform_lab.id
  cidr_block        = "10.0.1.0/24"
  availability_zone = "us-east-1a"

  tags = {
    Name        = "Terraform Lab Subnet"
    Environment = var.environment
  }
}


# EC2 Security Group
resource "aws_security_group" "terraform_lab" {
  name        = "terraform-lab-sg"
  description = "Security group for Terraform Lab EC2"
  vpc_id      = aws_vpc.terraform_lab.id

  # No inbound rules for this initial configuration

  # Allow outbound traffic
  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name        = "Terraform Lab Security Group"
    Environment = var.environment
  }
}







