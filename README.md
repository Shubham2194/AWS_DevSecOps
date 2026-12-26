# AWS_DevSecOps PIpeline Using Jenkins

AWS_DevSecOps

**Create Pipeline
**
<img width="3352" height="1992" alt="image" src="https://github.com/user-attachments/assets/48457ecb-0fe6-47e6-927a-85ad869d5447" />


<img width="3360" height="1752" alt="image" src="https://github.com/user-attachments/assets/7bd3b122-2aad-4c57-8aed-ca92babbeb0a" />


**Added two first steps and check Pipeline
**
```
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
        stage("deploy"){
            steps{
                echo 'deployed'
            
        }
    }
    }
}
```



<img width="3360" height="1756" alt="image" src="https://github.com/user-attachments/assets/5899ae08-9ddd-45f6-9198-174481d1ccb5" />

Console output prints - ANALYSIS SUCCESSFUL, you can find the results at: http://localhost:9000/dashboard?id=DevSecops

Let's check soanr:

<img width="3360" height="1824" alt="image" src="https://github.com/user-attachments/assets/d8f757ba-40ad-4347-84a5-4016bf720130" />

**Now we added OWASP and run pileline and it will take 15-20 MIN in first RUN
**
```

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
            timeout(time: 2 , unit: "MINUTES"){
            waitForQualityGate abortPipeline: false
            }
        }
    }
    stage("Trivy filesystem scan"){
        steps{
            sh 'triy fs --format table -o trivy-fs-report.html .'  
            }
        }
    }
}
```

<img width="3360" height="1702" alt="image" src="https://github.com/user-attachments/assets/2acd5339-204a-498e-9d6e-8417e477946c" />

Full CI devSecOps pipeline succdded

<img width="3348" height="1714" alt="image" src="https://github.com/user-attachments/assets/a9e50b5e-d4a3-4a5c-833b-905286b136d0" />

**Lets add CD part
**

```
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
```


<img width="3360" height="1778" alt="image" src="https://github.com/user-attachments/assets/e84ebaea-2c0c-44aa-a315-109e774af774" />

<img width="3360" height="1736" alt="image" src="https://github.com/user-attachments/assets/efb02f27-5f2b-49f5-ac9f-e3368038c9af" />






