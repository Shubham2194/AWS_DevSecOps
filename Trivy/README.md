# Trivy

(Scan whole file system and Image for any vulnerability)

#Linux OS
```nano trivy.sh
```

```
sudo apt-get install wget gnupg
wget -qO - https://aquasecurity.github.io/trivy-repo/deb/public.key | gpg --dearmor | sudo tee /usr/share/keyrings/trivy.gpg > /dev/null
echo "deb [signed-by=/usr/share/keyrings/trivy.gpg] https://aquasecurity.github.io/trivy-repo/deb generic main" | sudo tee -a /etc/apt/sources.list.d/trivy.list
sudo apt-get update -y
sudo apt-get install trivy -y
```

```
bash trivy.sh
```

#Mac OS
```
#!/bin/bash

echo "Installing Trivy on macOS..."
brew install trivy
echo "Verifying Trivy installation..."
trivy --version
echo "Trivy installation completed!"
```

<img width="3356" height="1156" alt="image" src="https://github.com/user-attachments/assets/d91887f6-aa13-48dc-9f30-2e4a1b178aa6" />


```
Test Trivy

Scan a Docker image:
trivy image nginx:latest

Scan your local filesystem:
trivy fs .

Scan Kubernetes configuration files:
trivy config .
```



<img width="3356" height="2028" alt="image" src="https://github.com/user-attachments/assets/48f0306c-9f8e-499e-9910-60bc05b30b5d" />

