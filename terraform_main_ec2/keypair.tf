resource "tls_private_key" "jumphost_key" {
  algorithm = "RSA"
  rsa_bits  = 4096
}

resource "aws_key_pair" "jumphost_key" {
  key_name   = "jumphost-key"
  public_key = tls_private_key.jumphost_key.public_key_openssh
}

output "jumphost_private_key_pem" {
  description = "Private key for SSH access to the jumphost EC2 instance. Save this securely."
  value       = tls_private_key.jumphost_key.private_key_pem
  sensitive   = true
}
