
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

        stage('Pull Docker Image') {
            steps {
                sh 'docker pull nourhan17/hello-python:latest'
            }
        }

        stage('Run Docker Container') {
            steps {
                sh 'docker run -d -p 127.0.0.1:5000:5000 --name hello-jenkins nourhan17/hello-python:latest'
            }
        }
    }
}
