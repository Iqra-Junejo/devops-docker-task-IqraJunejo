pipeline {
    agent any

    environment {
        DOCKERHUB_USERNAME = 'REPLACE-WITH-YOUR-DOCKERHUB-USERNAME'
        IMAGE_NAME = "${DOCKERHUB_USERNAME}/devops-task"
        IMAGE_TAG  = "v${BUILD_NUMBER}"
    }

    stages {
        stage('Checkout') {
            steps {
                // Jenkins pulls the repo automatically if this is a
                // Pipeline-from-SCM job; this stage is just for clarity.
                echo 'Source code checked out from GitHub.'
            }
        }

        stage('Build Docker Image') {
            steps {
                bat "docker build -t %IMAGE_NAME%:%IMAGE_TAG% -t %IMAGE_NAME%:latest ."
            }
        }

        stage('Login to Docker Hub') {
            steps {
                withCredentials([usernamePassword(
                    credentialsId: 'dockerhub-credentials',
                    usernameVariable: 'DOCKER_USER',
                    passwordVariable: 'DOCKER_PASS'
                )]) {
                    bat 'echo %DOCKER_PASS% | docker login -u %DOCKER_USER% --password-stdin'
                }
            }
        }

        stage('Push to Docker Hub') {
            steps {
                bat "docker push %IMAGE_NAME%:%IMAGE_TAG%"
                bat "docker push %IMAGE_NAME%:latest"
            }
        }

        stage('Run Container (smoke test)') {
            steps {
                bat "docker rm -f devops-task || exit 0"
                bat "docker run -d -p 3000:80 --name devops-task %IMAGE_NAME%:%IMAGE_TAG%"
            }
        }
    }

    post {
        success {
            echo 'Pipeline finished: image built, pushed to Docker Hub, and container running.'
        }
        failure {
            echo 'Pipeline failed — check the stage logs above.'
        }
    }
}
