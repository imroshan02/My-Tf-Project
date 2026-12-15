variable "name" {
  description = "Name of the alb"
  type = string
}

variable "vpc_id" {
  description = "VPC ID"
  type = string
}

variable "tags" {
  type    = map(string)
  default = {}
}

variable "allowed_ingress_cidrs" {
  description = "CIDRs allowed to reach the listener on port 80."
  type        = list(string)
  default     = ["0.0.0.0/0"]
}

variable "vpc_cidr" {
  description = "VPC CIDR. The ALB may only send traffic to targets inside it."
  type = string
}

variable "target_port" {
  description = "Port the targets listen on."
  type = number
  default = 80
}

variable "public_subnet_ids" {
  description = "public subnet id"
  type = list(string)
}

variable "deletion_protection" {
    type = bool
    default = false
}

variable "health_check_path" {
    type = string
    default = "/"
}


