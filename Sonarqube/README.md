# SonarQube

SonarQube analyzes source code for code quality and security issues, then reports a quality-gate result to Jenkins.

## Start SonarQube locally

With Docker available, start the Community Build container:

```bash
docker run -d --name sonarqube-server \
  -p 9000:9000 \
  -m 2g \
  -v sonarqube_data:/opt/sonarqube/data \
  -v sonarqube_extensions:/opt/sonarqube/extensions \
  sonarqube:lts-community
```

Open `http://localhost:9000`, sign in, and change the initial password. Keep the container and image version consistent when upgrading the local instance.

![SonarQube running in Docker](https://github.com/user-attachments/assets/118c8251-b386-420e-b7bc-e8784108eac3)

## Connect SonarQube to Jenkins

1. In SonarQube, create a project for this repository and create a user token for Jenkins.
2. In Jenkins, store the token as a Secret text credential.
3. In **Manage Jenkins → System**, add the SonarQube server with the name `Sonar` and select the token credential.
4. In **Manage Jenkins → Tools**, configure a SonarQube Scanner installation named `Sonar`.
5. In SonarQube, add a webhook pointing to the Jenkins endpoint `https://<jenkins-host>/sonarqube-webhook/`.
6. Set the project key and project name in the root `Jenkinsfile` if you use different values.

### SonarQube and Jenkins setup screenshots

![SonarQube first-run setup](https://github.com/user-attachments/assets/c78b41e3-5d15-44bc-b2b1-c0169651c76d)

![SonarQube webhook settings](https://github.com/user-attachments/assets/0d3b4158-4883-46a3-9c11-f62bbbcafb86)

![Jenkins webhook configuration](https://github.com/user-attachments/assets/77294cb8-d0db-46b5-99fc-763ba9de48e0)

![Creating a SonarQube token](https://github.com/user-attachments/assets/801a6108-40be-429e-ab71-29d5856a02a8)

![SonarQube token view](https://github.com/user-attachments/assets/6bf86e09-6d9a-4110-80a1-83327a587374)

![Jenkins SonarQube server configuration](https://github.com/user-attachments/assets/9226eb2c-b232-4c4e-95d1-f66896cffa0e)

![Adding the SonarQube token to Jenkins credentials](https://github.com/user-attachments/assets/0db98ba2-06d3-4fe6-91f4-5277ec988138)

![Jenkins SonarQube integration](https://github.com/user-attachments/assets/bedf146a-7f77-43e4-838f-0231c4beca97)

![SonarQube Scanner tool configuration](https://github.com/user-attachments/assets/8cc4df19-4275-455b-929d-8d92a47d8420)

Jenkins and SonarQube must be able to reach each other. When either runs in a container, `localhost` refers to that container; use a shared Docker network or a hostname reachable from both services. Avoid disabling webhook validation as a general fix.

## Pipeline behavior

The root pipeline runs the scanner through `withSonarQubeEnv('Sonar')` and then calls `waitForQualityGate`. The current setting is `abortPipeline: false`, so the gate result is recorded without stopping later stages. Set it to `true` to prevent deployment when the gate fails.

For Jenkins setup details, see [Jenkins README](../Jenkins/README.md). For the complete workflow, see the [project overview](../README.md).
