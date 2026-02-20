resource "aws_internet_gateway" "app_server" {
  vpc_id = var.vpc_id
  tags = {
    Name = var.igw_name
    Project = "devops-training"
  }
}