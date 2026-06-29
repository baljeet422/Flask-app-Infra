output "instance_id" {
  description = "EC2 Instance ID."
  value       = aws_instance.this.id
}

output "instance_arn" {
  description = "EC2 Instance ARN."
  value       = aws_instance.this.arn
}

output "public_ip" {
  description = "Public IP."
  value       = aws_instance.this.public_ip
}

output "public_dns" {
  description = "Public DNS."
  value       = aws_instance.this.public_dns
}

output "security_group_id" {
  description = "Security Group ID."
  value       = aws_security_group.this.id
}

output "key_pair_name" {
  description = "Key Pair Name."
  value       = aws_key_pair.this.key_name
}