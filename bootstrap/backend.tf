terraform {
  backend "s3" {
    bucket       = "tf-backend-my-project-0209"
    key          = "bootstrap/terraform.tfstate"
    region       = "us-east-1"
    use_lockfile = true
  }
}
