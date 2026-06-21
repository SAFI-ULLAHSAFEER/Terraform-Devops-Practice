# key pair for insatance for login
# insead of addding a public key in your main code
resource "aws_key_pair" "deployer" {
  key_name   = "terra-key-ec2"
  public_key = file("terra-key-ec2.pub") #use a file function to read a public key
}
#VPC & Security Group virtual private cloud needed
resource "aws_default_vpc" "default" {

}

resource "aws_security_group" "my_security_group" {
  name        = "automate-sg"
  description = "this will add an tf generated security group"
  vpc_id      = aws_default_vpc.default.id #Interpolation
  #inbound rules
  #now i have to give access of ssh 
  ingress {
    from_port   = 22 #source
    to_port     = 22 #destination
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"] #its a range so it is enclosed in list
    description = "SSH open"

  }
  ingress {
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
    description = "HTTP Open"
  }

  ingress {
    from_port   = 8000
    to_port     = 8000
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
    description = "flask app"
  }

  #Outbound rules   #from your instance to outside traffic
  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1" #semantically equivalent to all ports (means all ports )if you have to allow your ec2 instnace download from anywhere from the internet.
    cidr_blocks = ["0.0.0.0/0"]
    description = "All Access open outbound"
  }
  tags = {
    Name = "automate-sg"
  }
}
# Ec2 instance 

resource "aws_instance" "my_instance" {
  # count = 2 #meta argument
  for_each = tomap({
    "ec2_instance_micro" = "t2.micro"
     "ec2_instance_medium" = "t2.medium"
  })  # meta argument this will creaec2_instance_mediumte two instances and now if i want to access both the key and value of instance.
  
  depends_on = [ aws_security_group.my_security_group, aws_key_pair.deployer ]
  key_name        = aws_key_pair.deployer.key_name              #This concept is called interpolation which means it inherit or extract the values from terraform block.
  security_groups = [aws_security_group.my_security_group.name] #security_groups means multiple so i have to give it an array in this case.Also same interpolation concept is applied here.
  # instance_type   = var.ec2_instance_type                       #we can reference varaible by using var.(varaible_name).
  #now using for_each meta argument
  instance_type = each.value
  ami             = var.ec2_ami_id                              # Ubuntu Machine Amazon Machine Image means your Operating System
  user_data       = file("install_nginx.sh")                    #during instance creation first time if you have to install something give this file and user_data will run it.Also user data is an optional argumnet that allows you to run shellscripts or some commands at startup mean when instance is created.
  root_block_device {
    #volume_size = var.ec2_root_storage_size #we can reference varaible by using var.(varaible_name).
    #Now applying Conditional Expression
    volume_size = var.env == "prod" ? 20 : var.ec2_default_root_storage_size   #it is also know as ternary operator or condtional statement
    volume_type = "gp3"
  }
  tags = {
    # Name = "EC2-instance-terraform"
    #now using for_each meta argument
    Name = each.key               #which will be ec2_insatance_micro, and ec2_instance_medium
  }
}
#A server that is created manually on aws i want to automate through terraform 
resource "aws_instance" "my_new_instance" {
   ami = "ami-0b6d9d3d33ba97d99"       #i did not know anything about the instance that is on aws.
   instance_type = "t3.micro"
}

# import {
#   to = aws_key_pair.deployer
#   id = terra-key-ec2
# }