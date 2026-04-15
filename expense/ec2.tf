resource "aws_instance" "expense" {
  count = length(var.instance_names)
  ami           = data.aws_ami.ami_id.id
  instance_type = var.instance_names[count.index] == "db" ? "t3.micro" : "t2.micro"
  vpc_security_group_ids = [aws_security_group.allow_ssh.id]

  tags = merge(
    var.tags,
    {
      Name = var.instance_names[count.index]
      Module = var.instance_names[count.index]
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