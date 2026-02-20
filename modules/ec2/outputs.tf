output "instance_id" {
  description = "The ID of the EC2 instance"
  value       = aws_instance.app_server.id
  
}

output "public_ip" {
  description = "Public IP  of EC2 instance"
  value       = aws_instance.app_server.public_ip
  
}