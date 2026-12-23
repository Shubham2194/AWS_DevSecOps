# Stage 1: Grab the static Docker CLI binary
FROM docker:27-cli AS docker-cli

# Stage 2: Customize the official Jenkins LTS image
FROM jenkins/jenkins:lts-jdk21
USER root

# Copy Docker CLI from Stage 1
COPY --from=docker-cli /usr/local/bin/docker /usr/local/bin/docker

USER jenkins

# Pre-install plugins without the setup wizard
COPY plugins.txt /usr/share/jenkins/ref/plugins.txt
RUN jenkins-plugin-cli -f /usr/share/jenkins/ref/plugins.txt
