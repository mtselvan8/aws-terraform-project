# Compute outputs
output "ec2_id" {
  description = "Created ec2 instance"
  value       = aws_instance.web.id
}

output "ec2_ip" {
  description = "Created ec2 IP address"
  value       = aws_eip.ec2_eip.public_ip
}