output "instance_public_ip" {
    description = "The public Id address of the ec2 instance"
    value = aws_instance.my_server.public_ip

  
}

output "instance_url" {
    description = "the url to access the nginx"
    value = "http://&{aws_instance.myserver.public.ip}"  
}