pipeline {
    agent any

    environment {
        SONAR_HOME = tool 'Sonar'
        SECURITY_EMAIL = 'shubham.shastri1994@gmail.com'
        // Agentic AI settings retained for when the API call is re-enabled.
        // AI_API_URL = 'https://api.openai.com/v1/chat/completions'
        // AI_MODEL = 'gpt-4o-mini'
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
                    script {
                        def qualityGate = waitForQualityGate abortPipeline: false
                        env.SONAR_QUALITY_GATE = qualityGate.status
                    }
                }
            }
        }

        stage('Trivy filesystem scan') {
            steps {
                sh 'trivy fs --format json --output trivy-fs-report.json .'
                archiveArtifacts artifacts: 'trivy-fs-report.json', fingerprint: true
            }
        }

        stage('Deploy with Docker Compose') {
            steps {
                sh 'docker compose up -d --build'
            }
        }
    }

    post {
        always {
            script {
                // Rule-based report; no AI API credential or paid API request is needed.
                // Retained commented binding for re-enabling the AI summary later:
                // withCredentials([string(credentialsId: 'ai-api-key', variable: 'AI_API_KEY')]) {
                sh 'python3 scripts/security_summary.py'
                // }
                archiveArtifacts artifacts: 'security-summary.txt', allowEmptyArchive: true
                emailext(
                    to: "${env.SECURITY_EMAIL ?: env.BUILD_USER_EMAIL ?: ''}",
                    subject: "[${currentBuild.currentResult}] Security summary: ${env.JOB_NAME} #${env.BUILD_NUMBER}",
                    body: '${FILE,path="security-summary.txt"}',
                    attachLog: false
                )
            }
        }
    }
}
