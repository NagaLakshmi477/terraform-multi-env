terraform {
  required_providers {
    aws ={
        source = "hashicorp/aws"
        version = "5.98.0"
    }
  }
  backend "s3" {
    
    # dynamodb_table = "s3-bucket-state-demo"
  }
}

provider "aws" {
    region = "us-east-1"
  
}