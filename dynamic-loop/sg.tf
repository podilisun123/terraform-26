resource "aws_security_group" "allow_ports" {
  name        = "allow_ports"
  description = "Allow ports 22,80,8080,3306 traffic and all outbound traffic"

  dynamic "ingress" {
    for_each = var.ingress_rules
    content {
        from_port        = ingress.value["port"]
        to_port          = ingress.value["port"]
        protocol         = ingress.value["protocol"]
        cidr_blocks      = ingress.value["allowed_cidrs"]
    }
  }

  egress {
    from_port        = 0
    to_port          = 0
    protocol         = "-1"
    cidr_blocks      = ["0.0.0.0/0"]
  }
  

  tags = {
    Name = "allow_ports"
    Created = "sundar"
  }
}