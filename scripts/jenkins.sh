
#!/bin/bash

# Jenkins installation on Ubuntu EC2

# Update package repositories
sudo apt update -y

# Install Java 21 and fontconfig
sudo apt install fontconfig openjdk-21-jre -y

# Add the latest Jenkins LTS repository signing key
sudo mkdir -p /etc/apt/keyrings

sudo wget -O /etc/apt/keyrings/jenkins-keyring.asc \
  https://pkg.jenkins.io/debian-stable/jenkins.io-2026.key

# Add Jenkins LTS repository
echo "deb [signed-by=/etc/apt/keyrings/jenkins-keyring.asc]" \
  https://pkg.jenkins.io/debian-stable binary/ | sudo tee \
  /etc/apt/sources.list.d/jenkins.list > /dev/null

# Update package repositories
sudo apt update -y

# Install Jenkins
sudo apt install jenkins -y

# Enable and start Jenkins
sudo systemctl enable jenkins
sudo systemctl start jenkins

# Verify installations
java -version
sudo systemctl status jenkins --no-pager

