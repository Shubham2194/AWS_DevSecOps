#!/bin/bash

#linux 

#Jdk 21
sudo apt update -y && sudo apt install -y wget apt-transport-https gpg
wget -qO - https://packages.adoptium.net/artifactory/api/gpg/key/public | gpg --dearmor | sudo tee /etc/apt/trusted.gpg.d/adoptium.gpg > /dev/null
echo "deb https://packages.adoptium.net/artifactory/deb $(awk -F= '/^VERSION_CODENAME/{print$2}' /etc/os-release) main" | sudo tee /etc/apt/sources.list.d/adoptium.list
sudo apt update -y
sudo apt install -y temurin-21-jdk

java -version


#Jenkins
#Open jenkins.io > Click Download
#Stable > debian/ubuntu https://www.jenkins.io/doc/book/installing/linux/#debianubuntu
sudo mkdir -p /etc/apt/keyrings
sudo wget -O /etc/apt/keyrings/jenkins-keyring.asc https://pkg.jenkins.io/debian-stable/jenkins.io-2026.key
echo "deb [signed-by=/etc/apt/keyrings/jenkins-keyring.asc] https://pkg.jenkins.io/debian-stable binary/" | sudo tee /etc/apt/sources.list.d/jenkins.list > /dev/null

sudo apt update -y
sudo apt install -y fontconfig jenkins

# Docker Engine and Docker Compose plugin
sudo apt install -y ca-certificates curl
sudo install -m 0755 -d /etc/apt/keyrings
sudo curl -fsSL https://download.docker.com/linux/ubuntu/gpg -o /etc/apt/keyrings/docker.asc
sudo chmod a+r /etc/apt/keyrings/docker.asc
echo "deb [arch=$(dpkg --print-architecture) signed-by=/etc/apt/keyrings/docker.asc] https://download.docker.com/linux/ubuntu $(. /etc/os-release && echo \"$VERSION_CODENAME\") stable" | sudo tee /etc/apt/sources.list.d/docker.list > /dev/null
sudo apt update -y
sudo apt install -y docker-ce docker-ce-cli containerd.io docker-buildx-plugin docker-compose-plugin

docker compose version


#Mac

brew install --cask temurin@21
java -version


mkdir -p ~/jenkins-server && cd ~/jenkins-server
curl -fL https://get.jenkins.io/war-stable/latest/jenkins.war -o jenkins.war

ls -lh jenkins.war
nohup java -jar jenkins.war --httpPort=8080 > jenkins.log 2>&1 < /dev/null &
echo $! > jenkins.pid
echo "Jenkins is starting in the background. Log: $HOME/jenkins-server/jenkins.log"
