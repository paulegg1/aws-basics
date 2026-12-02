terraform {
  required_version = ">= 1.8.0"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }

  backend "s3" {
    bucket         = "aws-basics-state-a001" # Must match your S3 bucket name
    key            = "environments/production/terraform.tfstate" # Path inside the bucket
    region         = "eu-west-1"
    dynamodb_table = "terraform-state-locks" # Must match your DynamoDB table name
    encrypt        = true
  }
}

provider "aws" {
  region = "eu-west-1"
}

