# SonarQube
(Code security scan
Code vulenrabilities scan
Coding standard are followed) 


sonar-install.sh

```
#!/bin/bash
docker run -itd --name sonarqube-server -m 2g -p 9000:9000 sonarqube:lts-community
```
```
Update conatiner RAM if already deployed 

```
docker update --memory 2g --memory-swap 2g sonarqube-server
docker stats (check how much memory container is utilizing)
```

```
bash sonar-install.sh
```

<img width="3260" height="814" alt="image" src="https://github.com/user-attachments/assets/118c8251-b386-420e-b7bc-e8784108eac3" />

Step1- 
Setup gude to integrate with Jenkins -
1. Go to localhost:9090

   Initial Username and password is admin
   later update the password

<img width="3278" height="1406" alt="image" src="https://github.com/user-attachments/assets/c78b41e3-5d15-44bc-a2b1-c0169651c76d" />

**So we want project should be sent through Jenkins and Sonar should send back its reports , so we need Webhooks(which shoulb be secure through token
**

Step 2-
2. Go to Administrator Webhooks (Jenkins and Sonar need to communnicate with webhooks)   

But before this if you are on Local 

Disable Local Webhook Validation (for local testing)

You can turn off the validation check directly in SonarQube's global settings:
1. In SonarQube, go to Administration > Configuration > General Settings > Security (or Webhooks under Security, depending on your version).
2. Find Enable local webhooks validation (sonar.validateWebhooks) and toggle it off (false), then click Save.

<img width="3360" height="1618" alt="image" src="https://github.com/user-attachments/assets/0d3b4158-4883-46a3-9c11-f62bbbcafb86" />


3. Return to Administration > Configuration > Webhooks and create your Jenkins webhook using http://127.0.0.1:8080/sonarqube-webhook/

<img width="3352" height="1352" alt="image" src="https://github.com/user-attachments/assets/77294cb8-d0db-46b5-99fc-763ba9de48e0" />

Step3 -

Now we need to add Sonar URL to Jenkins as well (communication happens both ways)
Goto > Security > Users > Create Token for Administrator User 

<img width="3354" height="1264" alt="image" src="https://github.com/user-attachments/assets/801a6108-40be-429e-ab71-29d5856a02a8" />

<img width="1680" height="414" alt="image" src="https://github.com/user-attachments/assets/6bf86e09-6d9a-4110-80a1-83327a587374" />

Copy the Token add save it 

Step4 - Setup sonarQube Authentication in Jenkins

Go to Jenkins > Manage Jenkins > System > SonarQube servers

<img width="3300" height="1824" alt="image" src="https://github.com/user-attachments/assets/9226eb2c-b232-4c4e-95d1-f66896cffa0e" />

- Add the token in secret text

<img width="2858" height="1562" alt="image" src="https://github.com/user-attachments/assets/0db98ba2-06d3-4fe6-91f4-5277ec988138" />

<img width="1676" height="1162" alt="image" src="https://github.com/user-attachments/assets/bedf146a-7f77-43e4-838f-0231c4beca97" />

Step 5 - Sonarqube Gates Setup

Goto Manage Jeknins > Tools > SonarQube Scanner installations

<img width="3276" height="1356" alt="image" src="https://github.com/user-attachments/assets/8cc4df19-4275-455b-929d-8d92a47d8420" />


**Once we done this Our Jenkins and Sonar are integrated completely
**





