resource "aws_vpc" "common" {
  cidr_block = var.cidr_block

  tags = {
    Name = "${var.name}-vpc"
  }  
}