# OWASP Dependency-Check

OWASP Dependency-Check identifies known vulnerabilities in third-party dependencies by comparing dependency data with vulnerability information. In this project it is run from Jenkins against the repository workspace.

## Configure in Jenkins

1. Install the OWASP Dependency-Check Jenkins plugin.
2. In **Manage Jenkins → Tools**, add a Dependency-Check installation named `dc` (the root `Jenkinsfile` uses this name).
3. If the installation supports an NVD API key, store the key as a Jenkins credential and configure the installation to use it. Keep keys out of the repository.
4. Run the root pipeline. The `OWASP Dependency-Check` stage scans `./` and the publisher reads `dependency-check-report.xml`.

![OWASP Dependency-Check Jenkins tool configuration](https://github.com/user-attachments/assets/f6c267f6-4f4b-4fef-9c8b-4acc6bc04687)

The first scan can take longer while vulnerability data is downloaded and cached. Later scans can reuse the local data cache.

## Run the CLI locally

Install the Dependency-Check CLI using the official [OWASP Dependency-Check project](https://owasp.org/www-project-dependency-check/), then scan the repository:

```bash
dependency-check.sh --scan . --format XML --out dependency-check-report
```

Review the generated report for dependency names, affected versions, and vulnerability references. Findings need context: check whether the affected dependency and code path are used before deciding how to remediate.

## Pipeline behavior

The current pipeline publishes the XML report to Jenkins. It does not set a vulnerability threshold, so findings are reported but do not independently fail the build. Configure an explicit policy if you want selected severity levels to block deployment.
