output "instance_id" {
  description = "EC2 Instance ID"
  value       = aws_instance.demo.id
}

output "public_ip" {
  description = "Public IP of EC2"
  value       = aws_instance.demo.public_ip
}

output "availability_zone" {
  description = "Availability Zone"
  value       = aws_instance.demo.availability_zone
}
