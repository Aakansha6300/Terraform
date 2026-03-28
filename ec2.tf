resource "aws_key_pair" "my_key" {
  key_name   = "my_key"
  public_key = file("C:/Users/Aakansha/.ssh/id_ed25519.pub")
}
resource "aws_default_vpc" "default" {
  tags = {
    Name = "Default VPC"
  }
}

resource "aws_security_group" "my_sg"{
  name        = "automate_sg"
  description = "Allow TLS inbound traffic and all outbound traffic"
  vpc_id      = aws_default_vpc.default.id


ingress{
   from_port=22
   to_port=22
   protocol="tcp"
   cidr_blocks=["0.0.0.0/0"]
   description="ssh open"
}
ingress{
   from_port=80
   to_port=80
   protocol="tcp"
   cidr_blocks=["0.0.0.0/0"]
   description="http open"
}
ingress{
   from_port=8080
   to_port=8080
   protocol="tcp"
   cidr_blocks=["0.0.0.0/0"]
   description="flask app"
}
egress{
 from_port=0
 to_port=0
 protocol="-1"
 cidr_blocks=["0.0.0.0/0"]
 description="all access"
 }
}


resource "aws_instance" myinstace {
   key_name=aws_key_pair.my_key.key_name
   security_groups=[aws_security_group.my_sg.name]
   instance_type="t2.micro"
   ami="ami-0324bce2436ce02b2"

root_block_device{
  volume_size=15
  volume_type="gp3"
}

tags = {
  name="ec2terra"
}

}

