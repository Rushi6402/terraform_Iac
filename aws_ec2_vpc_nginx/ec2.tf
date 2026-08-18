

resource "aws_instance" "my_server" {

    ami = "ami-01a00762f46d584a1"
    instance_type = "t3.micro"
    subnet_id = aws_subnet.public_subnet.id
    vpc_security_group_ids = [ aws_security_group.nginx-sg.id ]
    associate_public_ip_address = true

    user_data = <<-EOF
          #!/bin/bash
        apt-get update -y
        apt-get install -y nginx
        systemctl enable nginx
         systemctl start nginx
       EOF
    
    tags = {
      Name = "nginx-server"
    }
  
}