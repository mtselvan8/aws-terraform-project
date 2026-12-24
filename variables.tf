# Descriping variables

variable "aws_region" {
  description = "AWS deployment region"
  type        = string
}

variable "availability_zone" {
  description = "AZs"
  type        = list(string)

}

variable "environment" {
  description = "Deployment is development"
  type        = string
}

variable "vpc_cidr" {
  description = "VPC CIDR block"
  type        = string
}

variable "subnet_cidr" {
  description = "Subnet CIDR block"
  type        = list(string)
}

variable "instance_type" {
  description = "EC2 instance type"
  type        = string
}

variable "ami_id" {
  description = "EC2 AMI ID"
  type        = string
}