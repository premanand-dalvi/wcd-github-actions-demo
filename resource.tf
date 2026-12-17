resource "aws_security_group" "web_sg" {
  name = "my_sg"
}

resource "aws_instance" "my_instacne" {
  ami = " ami-03d38154fc02812f7"
  instance_type= "t3.micro"
  vpc_security_group_ids = [aws_security_group.web_sg.id]

  tags = {
     Name = "webserver"
  }
}


