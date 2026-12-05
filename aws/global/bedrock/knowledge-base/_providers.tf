terraform {
  backend "s3" {
    bucket       = "yologger-terraform-state"
    key          = "aws/global/bedrock/knowledge-base/terraform.tfstate"
    region       = "ap-northeast-2"
    profile      = "yologram"
    encrypt      = true
    use_lockfile = true
  }

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.0" # S3 Vectors 리소스(aws_s3vectors_*)와 KB의 S3_VECTORS 저장소는 6.x부터 지원
    }
  }
}

provider "aws" {
  profile = "yologram"
  region  = "ap-northeast-2"
}
