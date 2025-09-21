output "public_ip_ALI" {
  description = "Public IP of the Jenkins + SonarQube EC2 instance"
  value       = aws_instance.jenkins_ec2_ALI.public_ip
}
