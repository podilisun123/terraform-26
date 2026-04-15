variable "ami_id" {
  type        = string
  default     = "ami-0220d79f3f480ecf5"
}
variable "instance_type" {
    type = string
    default = "t2.micro"
}
variable "tags" {
    type = map
    default = {
        Name = "DB"
    }
}
variable "sg_name" {
    type = string
    default = "allow_ssh"
}
variable "ssh_port" {
    type = number
    default = 22
}
variable "protocol" {
    default = "tcp"
}
variable "allowed_cidrs" {
    type = list(string)
    default = ["0.0.0.0/0"]
}
