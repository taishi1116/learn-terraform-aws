terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.92"
    }
  }
  required_version = ">= 1.2.0"

  backend "s3" {
    bucket         = "terraform-state-bucket"
    key            = "path/to/your/terraform.tfstate"
    region         = "ap-northeast-1"
    dynamodb_table = "your-lock-table"
    encrypt        = true
    
  }
}
