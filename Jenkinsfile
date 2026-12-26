pipeline{
    agent any
    environment{
        SONAR_HOME = tool "Sonar"
    }
    stages{
        stage("Checkout"){
            steps{
                git url: "https://github.com/Shubham2194/AWS_DevSecOps.git" , branch: "main"
            
        }
    }
        stage("SonarQube Quality Analysis") {
            steps{
                withSonarQubeEnv("Sonar"){
                    sh '''
                    $SONAR_HOME/bin/sonar-scanner -Dsonar.projectName=DevSecOps -Dsonar.projectKey=DevSecops
                    '''
                }
                
            }
        }
        stage("Owasp dependency check"){
            steps{
                dependencyCheck additionalArguments: "--scan ./" , odcInstallation: "dc"
                dependencyCheckPublisher pattern: "**/dependency-check-report.xml"
        }
    }
    stage("Sonar Quality gate Scan"){
        steps{
            timeout(time: 5 , unit: "MINUTES"){
            waitForQualityGate abortPipeline: false
            }
        }
    }
    stage("Trivy filesystem scan"){
        steps{
            sh 'trivy fs --format table -o trivy-fs-report.html .'  
            }
        }
        stage("deploy using docker"){
            steps{
                sh 'docker-compose up -d'
            }
        }
    }
}
