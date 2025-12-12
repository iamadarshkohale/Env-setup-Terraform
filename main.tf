provider "aws" {
  region =  "us-east-1"
}
resource "aws_instance" "my-web" {
  ami = var.ami
  instance_type = var.instance_type
  key_name = var.key_name
  vpc_security_group_ids = [aws_security_group.my-sg.id]
  tags = {
    Name = "jump-server"
  }
}
resource "aws_instance" "my-web1" {
  ami = var.ami
  instance_type = var.instance_type
  key_name = var.key_name
  vpc_security_group_ids = [ aws_security_group.my-sg.id ]
  tags = {
    Name = "app-server"
  }
}
resource "aws_instance" "my-web2" {
  ami = var.ami
  instance_type = var.instance_type
  key_name = var.key_name
  vpc_security_group_ids = [ aws_security_group.my-sg.id ]
  tags = {
    Name = "db-server"
  }
}
resource "aws_security_group" "my-sg" {
  name = "my-sg-01"
  description = "it allows ssh, http, https"
ingress  {
  description = "allow ssh"
  to_port = 22
  from_port = 22
  protocol = "tcp"
  cidr_blocks = ["0.0.0.0/0"]
}
ingress  {
    description = "allow http"
    to_port = 80
    from_port = 80
    protocol = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
}
ingress  {
    description = "allow https"
    to_port = 443
    from_port = 443
    protocol = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
}
egress  {
    description = "allow all traffic"
    to_port = 0
    from_port = 0
    protocol = -1
    cidr_blocks = ["0.0.0.0/0"]
}
}