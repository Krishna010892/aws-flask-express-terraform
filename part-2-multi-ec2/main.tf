provider "aws" {
  region = var.region
}

# ----------------------------
# Security Group for Flask
# ----------------------------
resource "aws_security_group" "flask_sg" {
  name        = "flask-sg"
  description = "Allow SSH and Flask port"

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

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }
}

# ----------------------------
# Security Group for Express
# ----------------------------
resource "aws_security_group" "express_sg" {
  name        = "express-sg"
  description = "Allow SSH, Express port, and Flask communication"

  ingress {
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  ingress {
    from_port   = 3000
    to_port     = 3000
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  ingress {
    from_port       = 5000
    to_port         = 5000
    protocol        = "tcp"
    security_groups = [aws_security_group.flask_sg.id]  # Allow Express to access Flask
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }
}

# ----------------------------
# Flask EC2 Instance
# ----------------------------
resource "aws_instance" "flask_ec2" {
  ami           = "ami-02b8269d5e85954ef"
  instance_type = var.instance_type
  key_name      = var.key_name

  security_groups = [aws_security_group.flask_sg.name]

  tags = {
    Name = "Flask-Backend-terraform"
  }

  user_data = <<-EOF
              #!/bin/bash
              apt update
              apt install -y python3 python3-pip git
              pip3 install flask
              mkdir -p /flask
              # Clone your Flask app here (or copy)
              # Example: git clone <repo> /flask
              nohup python3 /flask/app.py &
              EOF
}

# ----------------------------
# Express EC2 Instance
# ----------------------------
resource "aws_instance" "express_ec2" {
  ami           = "ami-02b8269d5e85954ef"
  instance_type = var.instance_type
  key_name      = var.key_name

  security_groups = [aws_security_group.express_sg.name]

  tags = {
    Name = "Express-Frontend-terraform"
  }

  user_data = <<-EOF
              #!/bin/bash
              apt update
              apt install -y nodejs npm git
              mkdir -p /express
              # Clone your Express app here (or copy)
              # Example: git clone <repo> /express
              cd /express
              npm init -y
              npm install express
              nohup node index.js &
              EOF
}
