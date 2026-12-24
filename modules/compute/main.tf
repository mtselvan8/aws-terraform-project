# EC2 inputs
resource "aws_instance" "web" {
  ami                    = var.ami_id
  instance_type          = var.instance_type
  subnet_id              = var.subnet_id[0]
  vpc_security_group_ids = [var.security_group]
  iam_instance_profile   = var.iam_instance_profile

  user_data = <<-EOF
    #!/bin/bash
    dnf update -y
    dnf install nginx -y
    systemctl enable nginx
    systemctl start nginx
    echo "<h1>Welcome to Terraform AWS Project</h1>" > /usr/share/nginx/html/index.html
EOF

  tags = {
    Name = "${var.environment}-web-server"
  }

}

resource "aws_eip" "ec2_eip" {
  domain = "vpc"
}

resource "aws_eip_association" "eip_asso" {
  instance_id   = aws_instance.web.id
  allocation_id = aws_eip.ec2_eip.id
}




















