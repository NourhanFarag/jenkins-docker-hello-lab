
pipeline {
    agent any

    stages {
        stage('Hello World') {
            steps {
                echo 'Hello Python'
            }
        }

        stage('Run Script') {
            steps {
                sh 'bash hello.sh'
            }
        }

        stage('Build Docker Image') {
            steps {
                sh 'docker build -t nourhan17/hello-python:latest .'
            }
        }

        stage('Push Docker Image') {
            steps {
                withCredentials([usernamePassword(
                    credentialsId: 'dockerhub-credentials',
                    usernameVariable: 'DOCKER_USER',
                    passwordVariable: 'DOCKER_TOKEN'
                )]) {
                    sh '''
                        set +x
                        echo "$DOCKER_TOKEN" | docker login -u "$DOCKER_USER" --password-stdin
                        docker push nourhan17/hello-python:latest
                    '''
                }
            }
        }

        stage('Run Docker Container') {
            steps {
                sh 'docker run -d -p 127.0.0.1:5000:5000 --name hello-jenkins nourhan17/hello-python:latest'
            }
        }
    }

    post {
        always {
            sh 'docker logout'
        }
    }
}
