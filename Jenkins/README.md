Install Jenkins and Setup devSecOps Pipeline with Github
Official Page - https://www.jenkins.io/doc/book/installing/linux/ 

I am installing Jenkins on my machine , you can also deploy using Docker.

Step 1 - Install Jenkins (Linux)

```
bash install.sh
```

<img width="959" height="475" alt="image" src="https://github.com/user-attachments/assets/422bd0ae-acce-4a50-9561-f55e6808cc0d" />


<img width="659" height="42" alt="image" src="https://github.com/user-attachments/assets/0a948eec-8efe-40b1-9664-b632250a80ef" />


Step 2 - 
Jenkins
<img width="863" height="381" alt="image" src="https://github.com/user-attachments/assets/3f2dd75b-8530-4b38-8150-62e258827e56" />

```
sudo systemctl status jenkins.service
```

<img width="950" height="298" alt="image" src="https://github.com/user-attachments/assets/b284e511-fba5-4788-b306-c05777af2f23" />


localhost:8080

<img width="958" height="470" alt="image" src="https://github.com/user-attachments/assets/0ccda59d-56b7-490a-b9a1-a0012cde9a78" />

Step 3 -
Setup Jenkins

Get admin pass
```
cat /var/lib/jenkins/secrets/initialAdminPassword
```

Install suggested plugins

<img width="959" height="461" alt="image" src="https://github.com/user-attachments/assets/40b67376-c1b4-4df8-b95e-0d1a7c8841b9" />

####
Install Jenkins (Macos)
###

```
mkdir -p ~/jenkins-server
cd ~/jenkins-server

curl -fL https://get.jenkins.io/war-stable/latest/jenkins.war -o jenkins.war

ls -lh jenkins.war

java -jar jenkins.war --httpPort=8080
```


Start Jenkins in the background
cd ~/jenkins-server

nohup java -jar jenkins.war --httpPort=8080 > jenkins.log 2>&1 &



2. Verify Jenkins is running
ps aux | grep jenkins


Or:
curl -I http://localhost:8080
cat /Users/apple/.jenkins/secrets/initialAdminPassword


3. Check Jenkins logs
tail -f ~/jenkins-server/jenkins.log


4. Stop Jenkins
pkill -f 'jenkins.war'


5. Access Jenkins
Task	Command
Start	nohup java -jar jenkins.war --httpPort=8080 > jenkins.log 2>&1 &
Logs	tail -f jenkins.log
Check	ps aux \| grep jenkins
Stop	pkill -f 'jenkins.war'



<img width="3358" height="1334" alt="image" src="https://github.com/user-attachments/assets/96d2a1d3-cd86-42b6-899b-f80c6e9c1a0d" />


6. Plugins that we need for our setup

Go to manage Jenkins > Plugins > Available Plugins
- Sonarqube Scanner
- Sonar Quality Gates
- OWASP Dependency-check
- Docker

<img width="3358" height="1096" alt="image" src="https://github.com/user-attachments/assets/47818239-27c5-4d28-bb9a-e9af9852ffaf" />

<img width="2708" height="1386" alt="image" src="https://github.com/user-attachments/assets/8ce12b0f-f639-425a-b358-d28549fb5bbb" />


