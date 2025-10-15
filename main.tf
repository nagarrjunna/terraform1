resource "aws_instance" "myvms" {
  count = 3
  ami = var.ami_id
  instance_type = "t3.micro"
  tags = {
    Name = "MyVM-${terraform.workspace}"
  }
}

