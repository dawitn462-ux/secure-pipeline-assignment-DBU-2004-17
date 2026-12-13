resource "aws_security_group" "good_sg" {
  name        = "restricted_ssh"
  description = "Security group allowing restricted SSH access"

  ingress {
    description = "SSH access from trusted private network"
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["10.0.0.0/8"]
  }
}

resource "aws_instance" "example" {
  ami                    = "ami-0c02fb55956c7d316"
  instance_type          = "t3.micro"
  vpc_security_group_ids = [aws_security_group.good_sg.id]
}
