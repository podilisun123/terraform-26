variable "instance_names" {
    default = {
        db = "t3.micro"
        backend = "t2.micro"
        frontend = "t2.micro" 
    }
}
variable "common_tags" {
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