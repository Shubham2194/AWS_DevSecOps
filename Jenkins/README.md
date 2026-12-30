# Jenkins

Jenkins orchestrates the pipeline in the repository root [`Jenkinsfile`](../Jenkinsfile). That pipeline checks out the code, runs SonarQube and OWASP Dependency-Check, waits for the SonarQube quality gate, runs Trivy, then deploys with Docker Compose.

`Jenkins/Jenkinsfile` is a separate build-only example. Use the root `Jenkinsfile` for the complete proof-of-concept pipeline.

## Install Jenkins

For Ubuntu/Debian, the repository includes [`install.sh`](install.sh):

```bash
cd Jenkins
bash install.sh
```

The script installs Java 21, Jenkins, Docker Engine, and the Docker Compose plugin. Review the script before running it, since it makes system-wide package and service changes.

For other installation methods, use the [official Jenkins installation guide](https://www.jenkins.io/doc/book/installing/).

After Jenkins starts, open `http://localhost:8080`. Get the initial administrator password on a Linux host with:

```bash
sudo cat /var/lib/jenkins/secrets/initialAdminPassword
```

Complete the setup wizard and install the suggested plugins.

### Setup screenshots

![Installing Jenkins](https://github.com/user-attachments/assets/422bd0ae-acce-4a50-9561-f55e6808cc0d)

![Jenkins installation output](https://github.com/user-attachments/assets/0a948eec-8efe-40b1-9664-b632250a80ef)

![Jenkins service setup](https://github.com/user-attachments/assets/3f2dd75b-8530-4b38-8150-62e258827e56)

![Jenkins service status](https://github.com/user-attachments/assets/b284e511-fba5-4788-b306-c05777af2f23)

![Jenkins setup wizard](https://github.com/user-attachments/assets/0ccda59d-56b7-490a-b9a1-a0012cde9a78)

![Installing suggested plugins](https://github.com/user-attachments/assets/40b67376-c1b4-4df8-b95e-0d1a7c8841b9)

## Configure tools and credentials

Install the Pipeline, SonarQube Scanner, and OWASP Dependency-Check plugins. Add these tools in **Manage Jenkins → Tools**:

| Tool | Name expected by pipeline |
| --- | --- |
| SonarQube Scanner | `Sonar` |
| OWASP Dependency-Check | `dc` |

In **Manage Jenkins → System**, configure a SonarQube server named `Sonar`. Store its token in Jenkins credentials and select that credential in the server configuration. Do not add tokens to a Jenkinsfile or commit them to Git.

Configure a SonarQube webhook to the Jenkins endpoint `/sonarqube-webhook/`. Use the Jenkins hostname and protocol reachable from the SonarQube service; `localhost` only works when both services share the same host network context.

Install Trivy on the Jenkins agent and make sure `trivy --version` works for the Jenkins user. The pipeline also needs the `docker` CLI, the Compose plugin, and permission to use the Docker daemon. Confirm that by running `docker compose version` and `docker info` as the Jenkins user.

See [SonarQube setup](../Sonarqube/README.md), [OWASP Dependency-Check](../Owasp/README.md), and [Trivy](../Trivy/README.md) for tool-specific instructions.

## Email the security summary

The root pipeline runs [`scripts/security_summary.py`](../scripts/security_summary.py) from `post { always { ... } }`. It creates a rule-based summary from available Trivy and OWASP Dependency-Check reports, optionally adds an advisory analysis from local Ollama, archives `security-summary.txt`, and emails it after the build, including when an earlier stage fails. No paid AI API key is needed. If Ollama is unavailable, the rule-based report is still generated.

Configure Jenkins before running the pipeline:

1. Install the **Email Extension** plugin and configure SMTP under **Manage Jenkins → System → Extended E-mail Notification**. Set a sender address and verify the Jenkins controller can reach the SMTP server.
2. Set `SECURITY_EMAIL` in the root `Jenkinsfile` to the recipient mailbox.
3. Confirm the Jenkins agent has Python 3. To use Ollama, make sure the agent can reach `http://localhost:11434/api/chat` and that the `llama3.2` model is pulled where Ollama runs.
4. Run the Pipeline job and check the archived `security-summary.txt` plus the email delivery.

The report includes severity totals and up to 40 findings. When SonarQube is unavailable, later scan stages may be skipped; the post-build email still runs and identifies reports that were not produced.

### Ollama connectivity

The root `Jenkinsfile` enables Ollama with `SUMMARY_PROVIDER=ollama`, `OLLAMA_MODEL=llama3.2`, and `OLLAMA_URL=http://localhost:11434/api/chat`. Test `curl http://localhost:11434/api/tags` from the Jenkins agent environment. If Jenkins runs directly on the same Mac as Ollama, `localhost` should work while the Ollama app or service is running. If Jenkins runs in a Docker container on macOS, `localhost` points inside Jenkins; use `http://host.docker.internal:11434/api/chat` in the Jenkinsfile and configure Ollama to listen on an address reachable from Docker. For a remote Jenkins agent, set `OLLAMA_URL` to an address reachable from that agent. The email now identifies connection failures and keeps the rule-based summary. Only scanner findings and build metadata are sent; Jenkins console logs are not included.

When Jenkins is in a macOS Docker container and Ollama needs to accept host-network connections, set `OLLAMA_HOST` before starting the Ollama app, then restart the app:

```bash
launchctl setenv OLLAMA_HOST "0.0.0.0:11434"
```

Use this only for a local Docker setup and do not expose the Ollama port to untrusted networks.

## Create the Pipeline job

1. Create a **Pipeline** job in Jenkins.
2. Select **Pipeline script from SCM**, choose Git, and enter the repository URL.
3. Set the branch to `main` and the script path to `Jenkinsfile`.
4. Save and run the job.

The quality gate currently uses `abortPipeline: false`. Jenkins records the result but continues to the Trivy scan and deployment even if the gate fails. Set it to `true` if the gate should block deployment.

## Run Jenkins from the WAR on macOS

The WAR method is useful for local experimentation. Install Java 21, then:

```bash
mkdir -p ~/jenkins-server
cd ~/jenkins-server
curl -fL https://get.jenkins.io/war-stable/latest/jenkins.war -o jenkins.war
nohup java -jar jenkins.war --httpPort=8080 > jenkins.log 2>&1 < /dev/null &
echo $! > jenkins.pid
```

Jenkins keeps running after the terminal closes. Open `http://localhost:8080`. Follow the startup log with `tail -f ~/jenkins-server/jenkins.log`; stop this WAR process with `kill "$(cat ~/jenkins-server/jenkins.pid)"`. The PID file belongs to this launch, so check the log if Jenkins failed to start or port 8080 was already in use.

For Jenkins to deploy through Docker, the process running the agent still needs access to a Docker CLI, Compose plugin, and daemon. A local WAR server by itself does not configure those.

### macOS and plugin screenshots

![Jenkins running locally on macOS](https://github.com/user-attachments/assets/96d2a1d3-cd86-42b6-899b-f80c6e9c1a0d)

![Jenkins plugin setup](https://github.com/user-attachments/assets/47818239-27c5-4d28-bb9a-e9af9852ffaf)

![Jenkins plugin configuration](https://github.com/user-attachments/assets/8ce12b0f-f639-425a-b358-d28549fb5bbb)
