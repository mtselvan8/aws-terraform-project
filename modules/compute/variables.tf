# Compute variables

variable "environment" {
  description = "Deployment environment"
  type        = string
}

variable "subnet_id" {
  description = "subnet id for EC2"
  type        = list(string)
}

variable "security_group" {
  description = "Secrity group for EC2"
  type        = string
}

variable "instance_type" {
  description = "Instance type for EC2"
  type        = string
}

variable "ami_id" {
  description = "AMI ID for EC2"
  type        = string
}

variable "iam_instance_profile" {
  description = "IAM istance profile for EC2"
  type        = string
}