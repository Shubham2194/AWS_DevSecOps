pipeline {
    agent any

    environment {
        SONAR_HOME = tool 'Sonar'
        SECURITY_EMAIL = 'shubham.shastri1994@gmail.com'
        SUMMARY_PROVIDER = 'ollama'
        OLLAMA_MODEL = 'llama3.2'
        OLLAMA_URL = 'http://127.0.0.1:11434/api/chat'
        SONAR_ANALYSIS_STATUS = 'not run'
        SONAR_ANALYSIS_ERROR = ''
    }

    stages {
        stage('Checkout') {
            steps {
                deleteDir()
                git url: 'https://github.com/Shubham2194/AWS_DevSecOps.git', branch: 'main'
            }
        }

        stage('Check Ollama connectivity') {
            steps {
                script {
                    def ollamaTagsUrl = env.OLLAMA_URL.replace('/api/chat', '/api/tags')
                    echo "Checking Ollama from Jenkins node: ${env.NODE_NAME}"
                    def ollamaStatus = sh(
                        script: "curl --fail --silent --show-error --max-time 3 '${ollamaTagsUrl}' >/dev/null",
                        returnStatus: true
                    )
                    if (ollamaStatus == 0) {
                        echo "Ollama is reachable from Jenkins node ${env.NODE_NAME}."
                    } else {
                        echo "Ollama is not reachable from Jenkins node ${env.NODE_NAME}; the security summary will show the connection failure."
                    }
                }
            }
        }

        stage('SonarQube analysis') {
            steps {
                script {
                    try {
                        withSonarQubeEnv('Sonar') {
                            sh '''
                                "$SONAR_HOME/bin/sonar-scanner" \
                                  -Dsonar.projectName=DevSecOps \
                                  -Dsonar.projectKey=DevSecops
                            '''
                        }
                        env.SONAR_ANALYSIS_STATUS = 'completed'
                    } catch (err) {
                        env.SONAR_ANALYSIS_STATUS = 'failed'
                        env.SONAR_ANALYSIS_ERROR = 'SonarQube analysis failed. The service may be down or unreachable; check the Jenkins console for the cause.'
                        throw err
                    }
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
                script {
                    def deployTag = "build-${env.BUILD_NUMBER}"
                    def rollbackTag = "rollback-${env.BUILD_NUMBER}"
                    withEnv(["IMAGE_TAG=${deployTag}", "ROLLBACK_TAG=${rollbackTag}"]) {
                        sh '''#!/bin/sh
                            set -eu
                            image='devsecops-backend'
                            previous_image=$(docker compose ps -q backend | xargs -r docker inspect --format='{{.Image}}' 2>/dev/null || true)

                            docker compose build backend
                            docker compose up -d --no-build backend

                            healthy=0
                            for attempt in $(seq 1 30); do
                                if curl --fail --silent http://127.0.0.1:3000/api/tasks >/dev/null; then
                                    healthy=1
                                    break
                                fi
                                sleep 2
                            done

                            if [ "$healthy" -eq 1 ]; then
                                echo "Deployment healthy with ${image}:${IMAGE_TAG}"
                                exit 0
                            fi

                            echo 'Deployment health check failed; rolling back.' >&2
                            if [ -n "$previous_image" ]; then
                                docker tag "$previous_image" "${image}:${ROLLBACK_TAG}"
                                IMAGE_TAG="$ROLLBACK_TAG" docker compose up -d --no-build backend
                                for attempt in $(seq 1 15); do
                                    if curl --fail --silent http://127.0.0.1:3000/api/tasks >/dev/null; then
                                        echo 'Previous image restored and healthy.'
                                        exit 1
                                    fi
                                    sleep 2
                                done
                                echo 'Rollback image did not become healthy.' >&2
                            else
                                echo 'No previous container image was available to restore.' >&2
                            fi
                            exit 1
                        '''
                    }
                }
            }
        }
    }

    post {
        always {
            script {
                sh 'python3 scripts/security_summary.py'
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
