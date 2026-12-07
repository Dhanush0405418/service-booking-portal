data "aws_ami" "amazon_linux" {
<<<<<<< HEAD
<<<<<<< HEAD
=======

>>>>>>> teammate2-terraform
=======

>>>>>>> origin/main
  most_recent = true

  owners = ["amazon"]

  filter {
    name   = "name"
    values = ["al2023-ami-*-x86_64"]
  }
}

resource "aws_instance" "booking_server" {
<<<<<<< HEAD
<<<<<<< HEAD
  ami                    = data.aws_ami.amazon_linux.id
  instance_type          = var.instance_type
  subnet_id              = aws_subnet.public_subnet.id
  vpc_security_group_ids = [aws_security_group.booking_sg.id]
  key_name               = var.key_name

  user_data = file("$terraform/user_data.sh)
=======
=======
>>>>>>> origin/main

  ami                    = data.aws_ami.amazon_linux.id
  instance_type          = var.instance_type

  subnet_id              = aws_subnet.public_subnet.id

  vpc_security_group_ids = [
    aws_security_group.booking_sg.id
  ]

  key_name = var.key_name

<<<<<<< HEAD
>>>>>>> teammate2-terraform
=======
>>>>>>> origin/main

  tags = {
    Name = "booking-portal-server"
  }
<<<<<<< HEAD
<<<<<<< HEAD
}

resource "aws_eip_association" "booking_eip" {
  instance_id = aws_instance.booking_server.id
  public_ip   = "13.203.121.49"
=======
>>>>>>> teammate2-terraform
=======
>>>>>>> origin/main
}