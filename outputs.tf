output "instance_hostname" {
  description = "value of the public DNS name of the EC2 instance"
  value       = module.ec2.public_ip
}