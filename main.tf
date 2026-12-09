terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.0"
    }
  }
}

provider "aws" {
  region  = "ap-south-1"
  profile = "accenture-training"
}

resource "aws_s3_bucket" "project" {
  bucket = "project-6-version-control-asmit-2026"

  tags = {
    Name        = "Project-6"
    Environment = "Development"
  }
}

output "bucket_name" {
  value = aws_s3_bucket.project.bucket
}