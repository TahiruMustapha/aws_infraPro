
resource "aws_vpc" "app_server" {
  cidr_block = var.vpc_cidr
  tags = {
    Name = var.vpc_name
    Project = "devops-training"
  }
}