variable "project" {
  default = "Roboshop"
}

variable "environment" {
 
}

variable "ami_id" {
    default = "ami-0220d79f3f480ecf5"
    type = string

}
variable "instance_type" {
  
}

variable "sg_name" {
  default = "allow-all"
}

variable "sg_discription" {
  default = "allowing all ports from all IP"
}

variable "from_port" {
  default = 0
}

variable "to_port" {
  default = 0
}

variable "common_tags" {
  default = {
    Project = "Roboshop"
    Terraform = "true"
  }
}

variable "instances" {
  default = ["mongodb","redis"]
}