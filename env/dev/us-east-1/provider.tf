provider "aws" {
  region              = "us-east-1"
  allowed_account_ids = [var.aws_account_id]

  default_tags {
    tags = {
      Project     = "My-Tf-Project"
      Environment = var.env
      ManagedBy   = "terraform"
    }
  }
}