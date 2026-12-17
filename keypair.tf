resource "aws_key_pair" "server1_key" {
  key_name = "instance_key"
  public_key = file("/home/akshay/.ssh/id_ed25519.pub")
}
