variable "force_delete" {
    description = "Allow destroy even if images exist. Keep false in prod."
    type        = bool
    default     = false
}

variable "name" {
    description = "Repository name "
    type = string
}

variable "tags" {
    description = "Extra tags."
    type        = map(string)
    default     = {}
}

variable "untagged_expire_days" {
  description = "Delete untagged images after this many days."
  type = number
  default = 12
}

variable "keep_last" {
    description  = "Keep only the most recent images"
    type = number
    default = 30
  
}
