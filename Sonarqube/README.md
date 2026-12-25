# SonarQube
(Code security scan
Code vulenrabilities scan
Coding standard are followed) 


sonar-install.sh

```
#!/bin/bash
docker run -itd --name sonarqube-server -p 9000:9000 sonarqube:lts-community
```

```
bash sonar-install.sh
```

<img width="3260" height="814" alt="image" src="https://github.com/user-attachments/assets/118c8251-b386-420e-b7bc-e8784108eac3" />


Setup gude to integrate with Jenkins -
1. Go to localhost:9090

   Initial Username and password is admin
   later update the password

<img width="3278" height="1406" alt="image" src="https://github.com/user-attachments/assets/c78b41e3-5d15-44bc-a2b1-c0169651c76d" />

**So we want project should be sent through Jenkins and Sonar should send back its reports , so we need Webhooks(which shoulb be secure through token
**
2. Go to Administrator Webhooks (Jenkins and Sonar need to communnicate with webhooks)   




