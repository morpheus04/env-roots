terraform {
  required_version = ">= 1.14.0"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }

  backend "s3" {
    bucket       = "qatipadvaws-tfstate-da-011226"
    key          = "test.tfstate"
    region       = "us-west-2"
    encrypt      = true
    use_lockfile = true
    #profile      = "qa-labs"
  }

}

provider "aws" {
  region  = var.region
  #profile = "qa-labs"

  ## QA Lab specific:
  ignore_tags {
    key_prefixes = ["ca-"]
  }
}
