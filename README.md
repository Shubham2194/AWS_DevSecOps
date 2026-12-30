# AI-Driven DevSecOps Jenkins POC

An end-to-end DevSecOps proof of concept for a small Node.js API. It explores how Jenkins can combine security scanning, failure handling, and emailed summaries, with agentic AI as the next capability in the workflow.

> 🎯 **Main POC demo:** Intentionally stop the SonarQube container, run the pipeline, and observe Jenkins handle the unavailable analysis service and send the post-build security email.

**Current behavior:** The AI API call is commented out because the OpenAI API account has no available API credits; ChatGPT access and API billing are separate. The email summary is currently rule-based from available Trivy and OWASP Dependency-Check reports. The project owner or Jenkins administrator can re-enable the retained AI call after arranging API access and adding the key as a Jenkins Secret Text credential. With SonarQube stopped, Jenkins may skip later scan stages; the `post { always { ... } }` block still creates and emails a report noting unavailable scan data.

The intended AI extension is to summarize scanner findings and, on failed builds, explain a carefully selected and redacted tail of the Jenkins console log. **Raw console-log analysis is not implemented in the current version**; uncommenting the existing request alone only sends the scanner context. SMTP email delivery works independently of the AI call.

This is a learning POC, not a production deployment. The API uses in-memory data, and deployment targets the Docker host available to the Jenkins agent.

## SonarQube outage and email demo

Stop the SonarQube container before running the Jenkins job to reproduce the failure scenario. The Jenkins `post { always { ... } }` action still runs the summary script and attempts to send the email, even when an earlier stage fails.

![Jenkins run with SonarQube intentionally stopped](https://github.com/user-attachments/assets/fff3d77f-a59b-428e-8bf3-22c916c5050f)

![Security summary email received after the run](https://github.com/user-attachments/assets/dff714c0-9fd8-4894-adfc-4cd29659b860)

## Pipeline overview

```text
Git checkout
    ↓
SonarQube code analysis
    ↓
OWASP Dependency-Check (third-party packages)
    ↓
SonarQube quality gate
    ↓
Trivy filesystem scan
    ↓
Docker Compose build and deploy
    ↓
HTTP health check with rollback to the prior image tag on failure
    ↓
Post-build security summary and email (runs after success or failure)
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
| `scripts/security_summary.py` | Parses scanner reports and creates the emailed summary; the AI API invocation is currently commented out |
| `agentic AI/README.md` | Email setup and notes for the retained AI integration |
| `Sonarqube/README.md` | SonarQube setup and Jenkins integration |
| `Owasp/README.md` | OWASP Dependency-Check setup |
| `Trivy/README.md` | Trivy installation and scan commands |
| `LINKEDIN_POST.md` | Draft announcement for this project |

## Prerequisites

- Docker Engine with the Docker Compose plugin
- Jenkins with a Linux agent that can run Docker commands
- SonarQube, with a project token and a webhook to Jenkins
- Jenkins plugins: Pipeline, SonarQube Scanner, and OWASP Dependency-Check
- Jenkins Email Extension plugin, configured SMTP, and `SECURITY_EMAIL` recipient
- Python 3 on the Jenkins agent for the summary script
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

The Docker Compose deployment tags each build as `build-<Jenkins build number>`, then checks `GET /api/tasks` for up to 60 seconds. If that check fails and a prior backend container exists, Jenkins restores its image and fails the build so the deployment issue remains visible. The Jenkins agent needs `curl`, Docker access, and permission to inspect and tag images. This rollback covers application health-check failures after Compose starts the new container.

## API endpoints

| Method | Endpoint | Description |
| --- | --- | --- |
| `GET` | `/api/tasks` | Return the in-memory task list |
| `POST` | `/api/tasks` | Add a task; JSON body: `{"title":"Example"}` |
| `DELETE` | `/api/tasks/:id` | Remove a task by ID |

## Current scope and next step

The pipeline scans and deploys the backend and emails a deterministic summary from available scan reports. The AI API request code is retained but commented out; no API key or API billing is needed for the current report. The next step is to re-enable the AI summary call and then evolve it toward reviewed remediation proposals.

## Tool guides

- [Jenkins setup](Jenkins/README.md)
- [SonarQube](Sonarqube/README.md)
- [OWASP Dependency-Check](Owasp/README.md)
- [Trivy](Trivy/README.md)
- [Agentic AI and email summary](agentic%20AI/README.md)
- [LinkedIn post draft](LINKEDIN_POST.md)

