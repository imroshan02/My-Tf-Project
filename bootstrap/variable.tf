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