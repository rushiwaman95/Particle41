terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }

  backend "s3" {
    bucket = "my-unique-company-tf-state" 
    key    = "terraform/terraform.tfstate"
    region = "us-east-1" 
    dynamodb_table = "terraform-lock"
    encrypt = true
  }
}

provider "aws" {
  region = var.aws_region
  
  default_tags {
    tags = {
      Environment = "Production"
      Project     = var.app_name
      ManagedBy   = "Terraform"
    }
  }
}