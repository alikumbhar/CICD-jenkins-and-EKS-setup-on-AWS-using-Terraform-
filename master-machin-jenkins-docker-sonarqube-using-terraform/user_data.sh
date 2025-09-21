#!/bin/bash
apt-get update -y

# Install Java (for Jenkins)
apt-get install -y openjdk-11-jdk

# Install Jenkins
curl -fsSL https://pkg.jenkins.io/debian-stable/jenkins.io.key | sudo tee           /usr/share/keyrings/jenkins-keyring.asc > /dev/null
echo deb [signed-by=/usr/share/keyrings/jenkins-keyring.asc]           https://pkg.jenkins.io/debian-stable binary/ | sudo tee           /etc/apt/sources.list.d/jenkins.list > /dev/null
apt-get update -y
apt-get install -y jenkins

systemctl enable jenkins
systemctl start jenkins

# Install Docker
apt-get install -y           apt-transport-https           ca-certificates           curl           software-properties-common
curl -fsSL https://download.docker.com/linux/ubuntu/gpg | apt-key add -
add-apt-repository           "deb [arch=amd64] https://download.docker.com/linux/ubuntu focal stable"
apt-get update -y
apt-get install -y docker-ce
usermod -aG docker jenkins
usermod -aG docker ubuntu
systemctl restart docker

# Install SonarQube (simple Docker container)
docker run -d --name sonarqube -p 9000:9000 sonarqube:latest
