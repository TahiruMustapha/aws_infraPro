resource "aws_instance" "app_server" {
   ami = var.ami_id
   instance_type = var.instance_type
   key_name = var.key_name
   subnet_id = var.subnet_id
   vpc_security_group_ids = var.vpc_security_group_ids
   associate_public_ip_address = true
   
   user_data = templatefile("${path.module}/user_data.sh",{
    html_content = file("${path.module}/index.html")
   })
   
  
   
   tags = {
     Name = var.instance_name
     Project = "devops-training"
   }
}