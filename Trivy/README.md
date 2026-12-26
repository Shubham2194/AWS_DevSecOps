# Trivy

Trivy scans filesystems, container images, configuration, and other artifacts for security issues. This proof of concept runs a filesystem scan against the Jenkins workspace.

## Install

On macOS with Homebrew:

```bash
brew install trivy
```

On Ubuntu/Debian, follow Aqua Security's current [Trivy installation instructions](https://trivy.dev/latest/getting-started/installation/). After installation, verify the command is available to the Jenkins agent user:

```bash
trivy --version
```

## Run scans

Scan the current project filesystem:

```bash
trivy fs .
```

Scan a container image:

```bash
trivy image nginx:latest
```

Scan infrastructure and Kubernetes configuration:

```bash
trivy config .
```

![Trivy installed and available](https://github.com/user-attachments/assets/d91887f6-aa13-48dc-9f30-2e4a1b178aa6)

![Trivy scan output](https://github.com/user-attachments/assets/48f0306c-9f8e-499e-9910-60bc05b30b5d)

## Pipeline behavior

The root `Jenkinsfile` runs `trivy fs` in table format and archives `trivy-fs-report.txt` in Jenkins. This is a filesystem scan; it does not scan a pushed image. Findings are reported but the pipeline currently has no Trivy severity threshold that blocks deployment.
