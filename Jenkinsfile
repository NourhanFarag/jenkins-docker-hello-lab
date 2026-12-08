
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
                sh 'docker build -t hello-nodejs:latest .'
            }
        }

        stage('Run Docker Container') {
            steps {
                sh 'docker run -d -p 127.0.0.1:3000:3000 --name hello-nodejs hello-nodejs:latest'
            }
        }
    }
}
