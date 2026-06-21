variable "ec2_instance_type" { #block will be varaible is resource and parameters will be name of variable
  default = "t2.micro"         # The benefit is i will create a one single file for variables.tf and put all varaibles in it.
  type    = string
}
variable "ec2_default_root_storage_size" { #you u can use any varaible name not specific like resource name
  default = 10
  type    = number
}

variable "ec2_ami_id" {
  default = "ami-0b6d9d3d33ba97d99" # default id will be ubuntu and if tomrrow i have to change the ami so i can update here.
  type    = string
}
#If my environment is production then my volume size will be 20Gb.
#If my environment is dev then my volume size will be 10GB.
#so i will create a varaible

variable "env" {
  default = "prod"
  type    = string
}