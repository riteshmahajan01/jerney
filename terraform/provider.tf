terraform {
  required_version = ">= 1.5.7"

  required_providers {
    aws = {
        source = "hashicorp/aws"
        version = "6.59.0, < 7.0.0"
    }
  }

  # Uncoment and configure for remote state (recommended for teams)
  # backend "s3" {
  # bucket  = "jerney-terraform-state"
  # key     = "eks/terraform.tfstate"
  # region = "us-east-1"
  # dynamodb_table = "jerney-tf-lock"
  # encrypt        = true
  # }
}

provider "aws" {
    region = var.aws_region

    default_tags {
        tags = {
            Project  = "Jerney"
            Environment = var.environment
            ManagedBy = "Terraform"
        }
    }
}