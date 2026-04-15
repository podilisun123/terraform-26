variable "ami_id" {
  type        = string
  default     = "ami-0220d79f3f480ecf5"
}
variable "instance_type" {
    type = string
    default = "t2.micro"
}
variable "instance_names" {
    default = ["db","backend","frontend"]
}
variable "tags" {
    type = map
    default = {
        Terraform = "true"
        Project = "Expense"
    }
}
