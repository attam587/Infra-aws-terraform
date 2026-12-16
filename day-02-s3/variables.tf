variable "aws_region" {
  description = "AWS region to deploy into"
  type        = string
  default     = "eu-central-1"
}

variable "aws_profile" {
  description = "AWS CLI profile"
  type        = string
  default     = "atta-dev"
}

variable "project" {
  description = "Project name used in resource names"
  type        = string
  default     = "infra-aws-tf"

  validation {
    condition     = can(regex("^[a-z0-9-]{3,20}$", var.project))
    error_message = "project must be 3-20 chars: lowercase letters, numbers, hyphens."
  }
}

variable "environment" {
  description = "Environment name"
  type        = string

  validation {
    condition     = contains(["dev", "staging", "prod"], var.environment)
    error_message = "environment must be dev, staging or prod."
  }
}

variable "enable_versioning" {
  description = "Keep old versions of objects"
  type        = bool
  default     = true
}

variable "force_destroy" {
  description = "Allow terraform destroy even if the bucket has objects (true only for learning/dev)"
  type        = bool
  default     = false
}