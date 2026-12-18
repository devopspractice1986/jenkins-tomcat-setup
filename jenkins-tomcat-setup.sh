#!/bin/bash

sudo mount -o remount,size=4G /tmp
sudo yum update -y
sudo wget -O /etc/yum.repos.d/jenkins.repo https://pkg.jenkins.io/rpm-stable/jenkins.repo
sudo rpm --import https://pkg.jenkins.io/rpm-stable/jenkins.io-2026.key
sudo yum upgrade -y
sudo yum install java-21-amazon-corretto -y
sudo yum install jenkins -y
sudo systemctl start jenkins
sudo systemctl enable jenkins
sudo yum install git maven -y

cd /opt
sudo wget https://dlcdn.apache.org/tomcat/tomcat-9/v9.0.124/bin/apache-tomcat-9.0.124.tar.gz
sudo tar -xvf /opt/apache-tomcat-9.0.124.tar.gz

cd /opt/apache-tomcat-9.0.124/webapps/manager/META-INF
sudo sed -i '/<Context/,/<\/Context>/c\<Context antiResourceLocking="false" privileged="true" >\n</Context>' context.xml

cd /opt/apache-tomcat-9.0.124/conf
sudo mv tomcat-users.xml tomcat-users_7dec2026.xml.bkp
sudo tee tomcat-users.xml > /dev/null <<'EOF'
<?xml version="1.0" encoding="utf-8"?>
<tomcat-users>
  <role rolename="manager-gui"/>
  <role rolename="manager-script"/>
  <role rolename="manager-status"/>
  <user username="tomcat" password="tomcat" roles="manager-gui, manager-script, manager-status"/>
</tomcat-users>
EOF

cd /opt/apache-tomcat-9.0.124/conf/
sudo sed -i 's/Connector port="8080"/Connector port="8090"/g' server.xml

sudo /opt/apache-tomcat-9.0.124/bin/startup.sh

