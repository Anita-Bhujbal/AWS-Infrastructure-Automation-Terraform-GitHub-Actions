output "instance_id" {
  description = "EC2 instance ID"
  value       = aws_instance.web.id
}

output "public_ip" {
  description = "Elastic IP assigned to the web server"
  value       = aws_eip.web.public_ip
}

output "public_dns" {
  description = "Public DNS name of the web server"
  value       = aws_instance.web.public_dns
}

output "security_group_id" {
  description = "EC2 security group ID"
  value       = aws_security_group.web.id
}

output "iam_role_name" {
  description = "EC2 IAM role name"
  value       = aws_iam_role.ec2.name
}

