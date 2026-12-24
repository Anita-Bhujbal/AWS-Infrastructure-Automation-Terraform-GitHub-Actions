output "vpc_id" {
  description = "VPC ID"
  value       = module.networking.vpc_id
}

output "public_subnet_ids" {
  description = "Public subnet IDs"
  value       = module.networking.public_subnet_ids
}

output "ec2_instance_id" {
  description = "EC2 instance ID"
  value       = module.compute.instance_id
}

output "ec2_public_ip" {
  description = "EC2 Elastic IP"
  value       = module.compute.public_ip
}

output "website_url" {
  description = "Nginx website URL"
  value       = "http://${module.compute.public_ip}"
}

output "iam_role_name" {
  description = "EC2 IAM role name"
  value       = module.compute.iam_role_name
}
