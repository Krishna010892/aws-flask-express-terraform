provider "aws" {
  region = var.region
}

resource "aws_security_group" "app_sg" {
  name = "flask-express-sg"

  ingress {
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  ingress {
    from_port   = 5000
    to_port     = 5000
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  ingress {
    from_port   = 3000
    to_port     = 3000
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }
}

resource "aws_instance" "single_ec2" {
  ami           = "ami-02b8269d5e85954ef" # Amazon Linux 2 (ap-south-1)
  instance_type = var.instance_type
  key_name      = var.key_name

  security_groups = [aws_security_group.app_sg.name]
  user_data       = file("user-data.sh")

  tags = {
    Name = "Flask-Express-Part1"
  }
}

# Flask backend EC2
resource "aws_instance" "flask_ec2" {
  ami           = "ami-02b8269d5e85954ef"
  instance_type = var.instance_type
  key_name      = var.key_name

  security_groups = [aws_security_group.flask_sg.name]

  tags = {
    Name = "Flask-Backend-terraform"  # Updated tag name
  }

  user_data = <<-EOF
              #!/bin/bash
              apt update
              apt install -y python3 python3-pip
              pip3 install flask
              mkdir -p /flask
              # Copy or git clone your Flask app into /flask
              nohup python3 /flask/app.py &
              EOF
}

# Express frontend EC2
resource "aws_instance" "express_ec2" {
  ami           = "ami-02b8269d5e85954ef"
  instance_type = var.instance_type
  key_name      = var.key_name

  security_groups = [aws_security_group.express_sg.name]

  tags = {
    Name = "Express-Frontend-terraform"  # Updated tag name
  }

  user_data = <<-EOF
              #!/bin/bash
              apt update
              apt install -y nodejs npm
              mkdir -p /express
              # Copy or git clone your Express app into /express
              cd /express
              npm init -y
              npm install express
              nohup node index.js &
              EOF
}

