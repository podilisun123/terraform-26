## ec2 variables
variable "ami_id" {
  type        = string
  default     = "ami-0220d79f3f480ecf5"
}
variable "instance_type" {
    type = string
    default = "t2.micro"
}
variable "instance_names" {
    default = ["db","frontend","backend"]
}
variable "tags" {
    type = map
    default = {
        Project = "Expense"
        Terraform = "True"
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

## r53 variables
variable "zone_id" {
    default = "Z09260522QXRKTRVKTF2I"
}
variable "zone_name" {
    default = "jnpndevops.online"
}