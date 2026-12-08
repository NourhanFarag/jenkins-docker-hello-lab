
pipeline {
    agent any

    stages {
        stage('Hello World') {
            steps {
                echo 'Hello World'
            }
        }

        stage('Run Script') {
            steps {
                sh '''
                    chmod +x hello.sh
                    ./hello.sh
                '''
            }
        }

        stage('Build Docker Image') {
            steps {
                sh 'docker build -t hello-lab:latest .'
            }
        }

        stage('Run Docker Container') {
            steps {
                sh 'docker run -d -p 127.0.0.1:5000:5000 --name hello-jenkins hello-lab:latest'
            }
        }
    }
}
