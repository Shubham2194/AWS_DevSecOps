# AWS DevSecOps Backend Pipeline

An end-to-end DevSecOps proof of concept for a small Node.js REST API. Jenkins runs source and dependency checks, evaluates the SonarQube quality gate, scans the workspace with Trivy, then deploys the backend with Docker Compose.

This repository demonstrates the pipeline workflow. It is not a production deployment: the API uses in-memory data, and the deployment target is the Docker host available to the Jenkins agent.

## Pipeline overview

```text
Git checkout
    ↓
SonarQube code analysis → quality gate
    ↓
OWASP Dependency-Check (third-party packages)
    ↓
Trivy filesystem scan
    ↓
Docker Compose build and deploy
```

The pipeline is defined in [`Jenkinsfile`](Jenkinsfile). The backend service and image build are defined by [`docker-compose.yml`](docker-compose.yml) and [`backend/Dockerfile`](backend/Dockerfile).

## Pipeline screenshots

These screenshots from the original setup show the Jenkins job, analysis, and deployment flow:

![Jenkins pipeline setup](https://github.com/user-attachments/assets/48457ecb-0fe6-47e6-927a-85ad869d5447)

![Jenkins pipeline configuration](https://github.com/user-attachments/assets/7bd3b122-2aad-4c57-8aed-ca92babbeb0a)

![Pipeline stages](https://github.com/user-attachments/assets/5899ae08-9ddd-45f6-9198-174481d1ccb5)

![SonarQube project dashboard](https://github.com/user-attachments/assets/d8f757ba-40ad-4347-84a5-4016bf720130)

![SonarQube analysis result](https://github.com/user-attachments/assets/2acd5339-204a-498e-9d6e-8417e477946c)

![Pipeline run](https://github.com/user-attachments/assets/a9e50b5e-d4a3-4a5c-833b-905286b136d0)

![Docker deployment pipeline](https://github.com/user-attachments/assets/e84ebaea-2c0c-44aa-a315-109e774af774)

![Docker deployment](https://github.com/user-attachments/assets/efb02f27-5f2b-49f5-ac9f-e3368038c9af)

## Repository layout

| Path | Purpose |
| --- | --- |
| `backend/` | Express API and its container image definition |
| `docker-compose.yml` | Local and pipeline deployment of the backend on port 3000 |
| `Jenkinsfile` | Main Jenkins pipeline: SonarQube, OWASP Dependency-Check, Trivy, deploy |
| `Jenkins/` | Jenkins installation notes, a custom image example, and a build-only pipeline example |
| `Sonarqube/README.md` | SonarQube setup and Jenkins integration |
| `Owasp/README.md` | OWASP Dependency-Check setup |
| `Trivy/README.md` | Trivy installation and scan commands |
| `LINKEDIN_POST.md` | Draft announcement for this project |

## Prerequisites

- Docker Engine with the Docker Compose plugin
- Jenkins with a Linux agent that can run Docker commands
- SonarQube, with a project token and a webhook to Jenkins
- Jenkins plugins: Pipeline, SonarQube Scanner, and OWASP Dependency-Check
- Trivy installed on the Jenkins agent

The main Jenkinsfile expects a Jenkins SonarQube server named `Sonar`, a Sonar scanner tool named `Sonar`, and a Dependency-Check installation named `dc`. Configure these under **Manage Jenkins → System/Tools**. Add the Sonar token through Jenkins credentials; do not put tokens in this repository.

See the tool-specific guides in the repository layout above for setup details.

## Run the backend locally

From the repository root:

```bash
docker compose up --build -d
```

Check the API:

```bash
curl http://localhost:3000/api/tasks
```

Stop the service:

```bash
docker compose down
```

## Configure Jenkins

1. Create a Pipeline job pointed at this repository and its root `Jenkinsfile`.
2. Configure the SonarQube server and scanner names as described above.
3. Configure OWASP Dependency-Check as `dc` and install Trivy on the agent.
4. Add a SonarQube webhook targeting `https://<jenkins-host>/sonarqube-webhook/` (use the address reachable from SonarQube).
5. Give the Jenkins agent access to the Docker daemon and Compose plugin used for deployment.
6. Run the job and review the Jenkins console, SonarQube project, and generated Dependency-Check and Trivy reports.

The quality gate is currently configured with `abortPipeline: false`, so Jenkins records the gate result but does not stop deployment when the gate fails. Change this setting if you want the gate to block deployment.

## API endpoints

| Method | Endpoint | Description |
| --- | --- | --- |
| `GET` | `/api/tasks` | Return the in-memory task list |
| `POST` | `/api/tasks` | Add a task; JSON body: `{"title":"Example"}` |
| `DELETE` | `/api/tasks/:id` | Remove a task by ID |

## Current scope and next step

The pipeline scans and deploys the backend. It does not automatically remediate findings yet. The planned next phase is to integrate an agentic AI workflow that can explain findings, propose code changes, and eventually open reviewable fixes with appropriate validation and human approval.

## Tool guides

- [Jenkins setup](Jenkins/README.md)
- [SonarQube](Sonarqube/README.md)
- [OWASP Dependency-Check](Owasp/README.md)
- [Trivy](Trivy/README.md)
- [LinkedIn post draft](LINKEDIN_POST.md)


**Intentionally stopped sonar Container to check Aagentic 
**

<img width="3360" height="1866" alt="image" src="https://github.com/user-attachments/assets/fff3d77f-a59b-428e-8bf3-22c916c5050f" />

Got Email

<img width="3360" height="1346" alt="image" src="https://github.com/user-attachments/assets/dff714c0-9fd8-4894-adfc-4cd29659b860" />

