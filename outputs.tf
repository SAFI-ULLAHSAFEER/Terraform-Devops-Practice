# output "ec2_public_ip" {                     #i need ec2 public ip address
#   #this willl be when you have one instance value = aws_instance.my_instance.public_ip # any Output will be on value and in this case the value wil give public ip of ec2 instance.
#   value =aws_instance.my_instance[*].public_ip  #in case of multiple instances we have to add [*] asterick array. what does it mean aws_instance resource type with resource name my_instance has multiple resources [*] and give me public ip of it public_ip.
# }

# output "ec2_public_dns" {
#   #This is for  a single instance value = aws_instance.my_instance.public_dns # so i will receive the output on screen of both public ip and public dns.
#  value = aws_instance.my_instance[*].public_dns

# } 

# output "ec2_private_ip" {
#   value = aws_instance.my_instance[*].private_ip # when you run terraform apply you will see attributes and we are accessing those attributes via interpolation.
# }

# Now using for_each argument

// Source - https://stackoverflow.com/a/64992041
// Posted by Martin Atkins, modified by community. See post 'Timeline' for change history
// Retrieved 2026-06-20, License - CC BY-SA 4.0

output "ec2_private_ip" {
  value = [
    for key in aws_instance.my_instance : key.private_ip
  ]
}

output "public_ip" {
  value = [
    for key in aws_instance.my_instance : key.public_ip
  ]
}

output "public_dns" {
  value = [
    for key in aws_instance.my_instance : key.public_dns
  ]
}