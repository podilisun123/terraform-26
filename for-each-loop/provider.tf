terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "6.40.0"
    }
  }
  backend "s3" {
    bucket = "sun78s"
    key    = "expense-foreach"
    region = "us-east-1"
    dynamodb_table = "new-table-78s"   
  }
}

provider "aws" {
  region = "us-east-1"
}