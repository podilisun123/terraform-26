resource "aws_instance" "dev" {
  count = length(var.instance_names)
  ami           = var.ami_id
  instance_type = var.instance_names[count.index] == "db" ? "t3.micro" : "t2.micro"

  tags = merge(
    var.tags,
    {
      Name = var.instance_names[count.index]
      Module = var.instance_names[count.index]
    }
  )
   
}
