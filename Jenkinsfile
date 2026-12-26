pipeline {
    agent any

    environment {
        SONAR_HOME = tool 'Sonar'
    }

    stages {
        stage('Checkout') {
            steps {
                git url: 'https://github.com/Shubham2194/AWS_DevSecOps.git', branch: 'main'
            }
        }

        stage('SonarQube analysis') {
            steps {
                withSonarQubeEnv('Sonar') {
                    sh '''
                        "$SONAR_HOME/bin/sonar-scanner" \
                          -Dsonar.projectName=DevSecOps \
                          -Dsonar.projectKey=DevSecops
                    '''
                }
            }
        }

        stage('OWASP Dependency-Check') {
            steps {
                dependencyCheck additionalArguments: '--scan ./', odcInstallation: 'dc'
                dependencyCheckPublisher pattern: '**/dependency-check-report.xml'
            }
        }

        stage('SonarQube quality gate') {
            steps {
                timeout(time: 5, unit: 'MINUTES') {
                    waitForQualityGate abortPipeline: false
                }
            }
        }

        stage('Trivy filesystem scan') {
            steps {
                sh 'trivy fs --format table --output trivy-fs-report.txt .'
                archiveArtifacts artifacts: 'trivy-fs-report.txt', fingerprint: true
            }
        }

        stage('Deploy with Docker Compose') {
            steps {
                sh 'docker compose up -d --build'
            }
        }
    }
}
