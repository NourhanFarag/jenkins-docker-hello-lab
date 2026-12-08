
pipeline {
    agent any

    stages {
        stage('Hello World') {
            steps {
                echo 'Hello Nginx'
            }
        }

        stage('Run Script') {
            steps {
                sh 'bash hello.sh'
            }
        }

        stage('Build Docker Image') {
            steps {
                sh 'docker build -t nourhan17/hello-nginx:latest .'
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
                        docker push nourhan17/hello-nginx:latest
                    '''
                }
            }
        }

        stage('Run Docker Container') {
            steps {
                sh 'docker run -d -p 127.0.0.1:8081:80 --name hello-nginx nourhan17/hello-nginx:latest'
            }
        }
    }

    post {
        always {
            sh 'docker logout'
        }
    }
}
