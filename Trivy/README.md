# Trivy

#Linux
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

#Mac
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

<img width="3360" height="652" alt="image" src="https://github.com/user-attachments/assets/0f3f2cb7-83be-4fe1-8deb-75f2fdf5dad0" />




Save and execute:
chmod +x trivy.sh
./trivy.sh
