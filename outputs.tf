output "ec2_public_ip" {                        #i need ec2 public ip address
    value = aws_instance.my_instance.public_ip  # any Output will be on value and in this case the value wil give public ip of ec2 instance.
}

output "ec2_public_dns" {
    value = aws_instance.my_instance.public_dns # so i will receive the output on screen of both public ip and public dns.
}

output "ec2_private_ip" { 
   value = aws_instance.my_instance.private_ip   # when you run terraform apply you will see attributes and we are accessing those attributes via interpolation.
}