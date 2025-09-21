resource "aws_security_group" "jenkins_sg_ALI" {
  name        = "jenkins-sg-ALI"
  description = "Allow SSH, Jenkins, and SonarQube access"
  vpc_id      = data.aws_vpc.default.id

  ingress {
    description = "SSH"
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  ingress {
    description = "Jenkins"
    from_port   = 8080
    to_port     = 8080
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  ingress {
    description = "SonarQube"
    from_port   = 9000
    to_port     = 9000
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

data "aws_vpc" "default" {
  default = true
}

data "aws_ami" "ubuntu_ALI" {
  most_recent = true
  owners      = ["099720109477"] # Canonical Ubuntu

  filter {
    name   = "name"
    values = ["ubuntu/images/hvm-ssd/ubuntu-focal-20.04-amd64-server-*"]
  }
}

resource "aws_instance" "jenkins_ec2_ALI" {
  ami                    = data.aws_ami.ubuntu_ALI.id
  instance_type          = var.instance_type_ALI
  key_name               = var.key_name_ALI
  vpc_security_group_ids = [aws_security_group.jenkins_sg_ALI.id]

  user_data = file("${path.module}/user_data.sh")

  tags = {
    Name = var.machine_name_ALI
  }
}
