output "instance_id" {
  description = "ID of the EC2 instance."
  value       = aws_instance.this.id
}

output "public_ip" {
  description = "Public IP address of the EC2 instance."
  value       = aws_instance.this.public_ip
}

output "security_group_id" {
  description = "ID of the security group."
  value       = aws_security_group.this.id
}

output "ami_id" {
  description = "AMI ID used for the instance."
  value       = data.aws_ami.al2023.id
}
