pipeline {
    agent any

    environment {
        IMAGE_NAME = 'student-app'
        CONTAINER_NAME = 'student-app-container'
        APP_PORT = '3000'
    }

    stages {

        stage('Clone') {
            steps {
                echo 'Cloning repository...'
                git 'https://github.com/YOUR_USERNAME/YOUR_REPO_NAME.git'
            }
        }

        stage('Build') {
            steps {
                echo 'Installing dependencies...'
                sh 'npm install'
                sh 'npm run build'
            }
        }

        stage('Test') {
            steps {
                echo 'Running tests...'
                sh 'npm test'
            }
        }

        stage('Docker Build') {
            steps {
                echo 'Building Docker image...'
                sh "docker build -t ${IMAGE_NAME} ."
            }
        }

        stage('Run Container') {
            steps {
                echo 'Stopping old container if running...'
                sh "docker rm -f ${CONTAINER_NAME} || true"
                echo 'Starting new container...'
                sh "docker run -d -p ${APP_PORT}:${APP_PORT} --name ${CONTAINER_NAME} ${IMAGE_NAME}"
                echo 'Container started successfully!'
            }
        }

    }

    post {
        success {
            echo 'Pipeline completed successfully! App is running on port 3000.'
        }
        failure {
            echo 'Pipeline failed. Please check the logs above.'
        }
    }
}
