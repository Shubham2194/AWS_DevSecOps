# Agentic AI security summary

The Jenkins pipeline uses AI to summarize findings from Trivy and OWASP Dependency-Check, then emails the summary after each build. The summary is advisory and does not modify code or control deployment.

## Jenkins setup

1. Install **Email Extension** and configure SMTP in **Manage Jenkins → System**.
2. Add a **Secret text** credential with ID `ai-api-key`. Set its secret value to your AI provider's API key. Do not store the key in this repository or Jenkinsfile.
3. Set `SECURITY_EMAIL` in the Jenkins environment to the recipient mailbox.

The Jenkins agent needs Python 3 and network access to the AI endpoint. The endpoint and model are configured in the root [`Jenkinsfile`](../Jenkinsfile). The script that creates the report is [`scripts/security_summary.py`](../scripts/security_summary.py).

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



