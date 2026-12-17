#instance
resource "aws_instance" "srvr" {
  ami = data.aws_ami.amazon_linux.id
  instance_type = "t3.micro"
  tags = {
    Name = "server1"
  }
  key_name = aws_key_pair.server1_key.key_name
  vpc_security_group_ids = [aws_security_group.sg_ssh.id]
  connection {
    type = "ssh"
    user = "ec2-user"
    host = self.public_ip
    private_key = file("/home/akshay/.ssh/id_ed25519")
  }
  provisioner "file" {
    source = "vars.tf"
    destination = "/home/ec2-user/vars.tf"
  }
}
############################################################
output "ssh-command" {
  value = "ssh ec2-user@${aws_instance.srvr.public_ip}"
}
###########################################################
