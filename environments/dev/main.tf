provider "aws" {
  region = "ap-northeast-1"
}

module "aws_vpc" {
  source = "../../modules/vpc"

  environment     = "dev"
  service_name    = "test-service"
  cidr_block      = "10.0.0.0/16"
  azs             = ["ap-northeast-1a", "ap-northeast-1c", "ap-northeast-1d"]
  private_subnets = ["10.0.1.0/24", "10.0.2.0/24"]
  public_subnets  = []
}
