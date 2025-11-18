variable "aws_region" {
  description = "AWS region"
  type        = string
  default     = "ap-south-1"
}

variable "aws_profile" {
  description = "Named AWS CLI profile"
  type        = string
  default     = "default"
}

variable "project_name" {
  description = "Project name prefix"
  type        = string
  default     = "rag-demo"
}

variable "env" {
  description = "Environment name"
  type        = string
  default     = "dev"
}
