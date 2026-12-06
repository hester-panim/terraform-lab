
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

