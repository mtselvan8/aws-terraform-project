# Outputs

#VPC
output "vpc_id" {
  description = "Created VPC ID"
  value       = aws_vpc.my_vpc.id
}

#subnets
output "public_subnet_id" {
  description = "Created subnet ID"
  value       = aws_subnet.public[*].id
}

#Security group
output "security_group" {
  description = "Created security group"
  value       = aws_security_group.web.id
}