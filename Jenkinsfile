pipeline {
    agent any

    stages {
        stage('Test Jenkins') {
            steps {
                echo 'Jenkins fonctionne correctement !'
            }
        }

        stage('Build Docker Image') {
            steps {
                sh 'docker build -f jenkins/test/Dockerfile -t test-jenkins .'
            }
        }

        stage('Test Docker Container') {
            steps {
                sh 'docker run --rm test-jenkins'
            }
        }
    }
}
#message
