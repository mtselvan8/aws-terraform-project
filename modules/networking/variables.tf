# Networking Variables

variable "environment" {
  description = "Deployment environment"
  type        = string
}

variable "vpc_cidr" {
  description = "VPC CIDR Block"
  type        = string
}

variable "subnet_cidr" {
  description = "Subnet CIDR block"
  type        = list(string)
}

variable "availability_zone" {
  description = "Availability Zone"
  type        = list(string)
}