terraform {
  required_providers {
    aws = {
      source  = "hashiCorp/aws"
      version = "~> 5.92"
    }
  }
  required_version = ">= 1.2"
}