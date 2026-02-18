resource "tls_private_key" "key_pair" {
  algorithm = "RSA"
  rsa_bits = 4096
}

resource "aws_key_pair" "webserver_kp" {
    key_name = "webserver-kp"
    public_key = tls_private_key.key_pair.public_key_openssh
  
}

resource "local_file" "private_key" {
    content = tls_private_key.key_pair.private_key_pem
    filename = "<Your_Path>"
    file_permission = "0400"
  
}