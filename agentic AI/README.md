# Agentic AI security summary

This POC uses local Ollama to add advisory analysis to a Jenkins security summary. The pipeline first creates a rule-based summary from available Trivy and OWASP Dependency-Check findings, then asks the local `llama3.2` model to explain findings and suggest review steps. No Claude or OpenAI API key is needed. If Ollama is unavailable, the rule-based summary is still archived and emailed.

## Install and start Ollama

### macOS

1. Download and install the [Ollama macOS app](https://ollama.com/download/mac), then open Ollama. The app starts the local Ollama service.
2. In Terminal, download the model used by this project:

   ```bash
   ollama pull llama3.2
   ```

   ![Pulling the llama3.2 model in Terminal](https://github.com/user-attachments/assets/72fb2e55-1c2e-400b-b8f9-4032c22f3ff1)

3. Check that the model is installed and the local API is responding:

   ```bash
   ollama list
   curl http://localhost:11434/api/tags
   ```

   The response should list `llama3.2:latest`.

If the API is not running, start the service in a Terminal window with `ollama serve` and leave that process running. The desktop app normally starts it for you.

![Starting the local Ollama service with ollama serve](https://github.com/user-attachments/assets/9ae3befd-87e2-48e2-8ab2-1e501faf3ca1)

![Ollama service running locally](https://github.com/user-attachments/assets/c3c97de9-b768-4958-a883-bee2fcc20b6e)

### Linux

Install Ollama using the [official Linux instructions](https://ollama.com/download/linux), then pull and verify the same model:

```bash
ollama pull llama3.2
ollama list
curl http://localhost:11434/api/tags
```

The model download is about 2 GB. No Claude or OpenAI API key is needed for local inference.

## Jenkins setup

1. Install **Email Extension** and configure SMTP in **Manage Jenkins → System**.
2. Set `SECURITY_EMAIL` in the root `Jenkinsfile` to the recipient mailbox.

The Jenkins agent needs Python 3 and network access to the Ollama API. The root [`Jenkinsfile`](../Jenkinsfile) sets `SUMMARY_PROVIDER=ollama`, `OLLAMA_MODEL=llama3.2`, and `OLLAMA_URL=http://localhost:11434/api/chat`. Check the API from the Jenkins agent environment with `curl http://localhost:11434/api/tags`. If Jenkins runs directly on the same Mac as Ollama, keep `localhost` and make sure the Ollama app is running. If Jenkins runs in a macOS Docker container, use `http://host.docker.internal:11434/api/chat` and configure Ollama to accept connections from Docker. If Jenkins is remote, use an Ollama host address reachable from that agent.

The model receives scanner findings and build metadata, not Jenkins console logs. Its output is advisory and does not approve deployment or apply fixes. The deterministic findings remain in the report if Ollama cannot be reached. The report is emailed through the existing SMTP setup.

After setup, run the Jenkins pipeline. It archives `security-summary.txt` and sends the report using the configured SMTP server.


If you’re using Gmail, fill the visible fields like this:

Jenkins field	Value
SMTP server	smtp.gmail.com
SMTP Port	587
Default user e-mail suffix	Leave blank

Open Advanced under SMTP server and enable authentication. Use your full Gmail address as the username and a Google App Password as the password. Then enable TLS/STARTTLS if that option appears.

**Creating app password , enable 2 step verification
**
```
https://myaccount.google.com/apppasswords
```

<img width="3360" height="1518" alt="image" src="https://github.com/user-attachments/assets/148b9372-7ef8-459c-9b5f-8cbc65a78202" />


<img width="2936" height="974" alt="image" src="https://github.com/user-attachments/assets/a64c3b38-e0ec-4669-93d8-c4053aeb29b5" />

now add this as secret in jenkins , Use your full Gmail address as the username and a Google App Password as the password

<img width="3338" height="1286" alt="image" src="https://github.com/user-attachments/assets/5e2b8326-b0be-4b63-ae07-12a4e55485b9" />



