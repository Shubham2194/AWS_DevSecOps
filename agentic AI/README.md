# Agentic AI security summary

This POC explores an agentic AI security summary in Jenkins. The AI API request is currently commented out because the OpenAI API account has no available API credits. ChatGPT access and OpenAI API billing are separate. The active pipeline creates a deterministic summary from available Trivy and OWASP Dependency-Check findings and emails it through the configured SMTP server. The AI request implementation remains in `scripts/security_summary.py`.

## Jenkins setup

1. Install **Email Extension** and configure SMTP in **Manage Jenkins → System**.
2. Set `SECURITY_EMAIL` in the root `Jenkinsfile` to the recipient mailbox.

The Jenkins agent needs Python 3. No AI API key or API billing is needed while the AI invocation remains commented out. The project owner or a Jenkins administrator can re-enable it after confirming API credits are available: add the key as a Jenkins **Secret text** credential with ID `ai-api-key`, uncomment the AI settings and credentials binding in the root [`Jenkinsfile`](../Jenkinsfile), then uncomment the `request_summary(context)` call in [`scripts/security_summary.py`](../scripts/security_summary.py). Never commit the API key.

The retained OpenAI request currently summarizes scanner findings and build metadata. It does not yet analyze Jenkins console logs. For that, the pipeline must first pass a limited, secret-redacted excerpt of the failed build log into the request context. Once generated, the report can be emailed through the existing SMTP setup whether OpenAI is enabled or not.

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


**Now lets create Open AI api-key 
**

go to https://platform.openai.com/api-keys

<img width="3354" height="1588" alt="image" src="https://github.com/user-attachments/assets/682f92c6-00ea-4088-9435-560262323f95" />


<img width="3336" height="546" alt="image" src="https://github.com/user-attachments/assets/2c832642-da81-4c5a-9168-d094a85aa712" />

Now go to Manage Jenkins > credentials  > Add a Secret text credential with ID ai-api-key


<img width="3330" height="1426" alt="image" src="https://github.com/user-attachments/assets/dc9537ac-b25a-42a9-b4ca-8e35b7901a86" />

# Local Ollama run

```
ollama serve
```
<img width="2376" height="576" alt="image" src="https://github.com/user-attachments/assets/9ae3befd-87e2-48e2-8ab2-1e501faf3ca1" />


<img width="3360" height="612" alt="image" src="https://github.com/user-attachments/assets/c3c97de9-b768-4958-a883-bee2fcc20b6e" />


```
ollama pull llama3.2
```

<img width="2378" height="630" alt="image" src="https://github.com/user-attachments/assets/72fb2e55-1c2e-400b-b8f9-4032c22f3ff1" />




