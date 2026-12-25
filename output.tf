# Networking output
output "vpc_id" {
  value = module.networking.vpc_id
}

output "ec2_id" {
  value = module.compute.ec2_id
}

output "Public_ip" {
  value = module.compute.ec2_ip
}
output "s3_bucket_name" {
  value = aws_s3_bucket.artifacts.id
}
output "application_url" {
  value = "http://${module.compute.ec2_ip}"
}