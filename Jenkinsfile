
pipeline {
    agent any

    stages {
        stage('Hello World') {
            steps {
                echo 'Hello Node.js'
            }
        }

        stage('Run Script') {
            steps {
                sh 'bash hello.sh'
            }
        }

        stage('Build Docker Image') {
            steps {
                sh 'docker build -t nourhan17/hello-nodejs:latest .'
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
                        docker push nourhan17/hello-nodejs:latest
                    '''
                }
            }
        }

        stage('Run Docker Container') {
            steps {
                sh 'docker run -d -p 127.0.0.1:3000:3000 --name hello-nodejs nourhan17/hello-nodejs:latest'
            }
        }
    }

    post {
        always {
            sh 'docker logout'
        }
    }
}
