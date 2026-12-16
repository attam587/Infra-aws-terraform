provider "aws" {
  region  = var.aws_region
  profile = var.aws_profile

  default_tags {
    tags = {
      Project   = "Infra-aws-terraform"
      ManagedBy = "Terraform"
      Owner     = "Atta"
    }
  }
}

data "aws_caller_identity" "current" {}