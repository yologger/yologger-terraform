terraform {
  backend "s3" {
    bucket       = "yologger-terraform-state"
    key          = "aws/global/tfstate/terraform.tfstate"
    region       = "ap-northeast-2"
    profile      = "yologram"
    encrypt      = true
    use_lockfile = true
  }

  required_version = ">= 1.10" # S3 backend use_lockfile 은 1.10부터 지원

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

provider "aws" {
  profile = "yologram"
  region  = "ap-northeast-2"
}
