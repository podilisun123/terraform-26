resource "aws_instance" "expense" {
  for_each = var.instance_names
  ami           = data.aws_ami.ami_id.id
  instance_type = each.key == "db" ? each.value : each.value
  vpc_security_group_ids = [aws_security_group.allow_ssh.id]

  tags = merge(
    var.common_tags,
    {
      Name = each.key
      Module = each.key
    }
  )
}
resource "aws_security_group" "allow_ssh" {
  name        = var.sg_name
  description = "Allow ssh inbound traffic and all outbound traffic"

  ingress {
    from_port        = var.ssh_port
    to_port          = var.ssh_port
    protocol         = var.protocol
    cidr_blocks      = var.allowed_cidrs
  }

  egress {
    from_port        = 0
    to_port          = 0
    protocol         = "-1"
    cidr_blocks      = var.allowed_cidrs
  }
  

  tags = {
    Name = "allow_ssh"
    Created = "sundar"
  }
}