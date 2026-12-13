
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

  #checkov:skip=CKV2_AWS_5: Security group is defined for this static analysis exercise and is not deployed.
}
