variable "aws_region" {
  description = "Region where bootstrap files and state bucket live"
  type        = string
  default     = "us-east-1"
}
variable "aws_account_id" {
  description = "AWS account ID where terraform run against"
  type        = string

  validation {
    condition     = length(var.aws_account_id) == 12
    error_message = "AWS account ID must be 12 digits long."
  }
}
variable "project" {
  description = "Project name to use for naming resources"
  type        = string
  default     = "My-Tf-Project"
}


variable "state_bucket_name" {
  description = "Globally unique S3 bucket name for Terraform state."
  type        = string
  default     = "tf-backend-my-project-0209"
}

# following variables for githubv actions to assume roles

variable "github_owner" {
  description = "GitHub user or org that owns the repo."
  type        = string
  default     = "imroshan02"
}

variable "github_repo" {
  description = "Repository allowed to assume the roles."
  type        = string
  default     = "My-Tf-Project"
}

variable "environments" {
  description = "Environments that get an apply role."
  type        = set(string)
  default     = ["dev", "stage", "prod"]
}

#adding github repo and user IDs
variable "github_owner_id" {
  description = "Immutable GitHub user ID of the repo owner."
  type        = string
  default     = "368849197"
}

variable "github_repo_id" {
  description = "Immutable GitHub repository ID."
  type        = string
  default     = "1496089581"
}