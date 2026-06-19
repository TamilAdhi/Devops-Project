// Jenkins Declarative Pipeline
// Triggered automatically on every push to GitHub (via webhook)

pipeline {
    agent any

    environment {
        IMAGE_NAME = "tamiladi-portfolio"
        CONTAINER_NAME = "portfolio-site"
        APP_PORT = "8080"
    }

    stages {

        stage('Checkout Code') {
            steps {
                // Pulls the latest code from GitHub
                checkout scm
            }
        }

        stage('Build Docker Image') {
            steps {
                // Builds a new Docker image from the Dockerfile
                sh 'docker build -t $IMAGE_NAME .'
            }
        }

        stage('Stop Old Container') {
            steps {
                // Removes any previously running version (ignore error if none exists)
                sh 'docker rm -f $CONTAINER_NAME || true'
            }
        }

        stage('Deploy New Container') {
            steps {
                // Runs the new image, mapping container port 80 to host port 8080
                sh 'docker run -d --name $CONTAINER_NAME -p $APP_PORT:80 $IMAGE_NAME'
            }
        }

        stage('Verify Deployment') {
            steps {
                // Simple health check — confirms the site responds
                sh 'sleep 3 && curl -f http://localhost:$APP_PORT || exit 1'
            }
        }
    }

    post {
        success {
            echo 'Deployment successful — site is live on port 8080'
        }
        failure {
            echo 'Pipeline failed — check logs above for the failing stage'
        }
    }
}
