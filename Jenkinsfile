

pipeline {
    agent any

    stages {
        stage('Checkout') {
            steps {
                echo 'Checking out Student Management System'
                checkout scm
            }
        }

        stage('Verify Docker') {
            steps {
                echo 'Checking Docker installation'
                bat 'docker version'
            }
        }

        stage('Build Docker Image') {
            steps {
                echo 'Building Student Management System Docker image'
                bat 'docker build -t student-management-system:latest .'
            }
        }

        stage('Verify Docker Image') {
            steps {
                bat 'docker images student-management-system'
            }
        }
    }

    post {
        success {
            echo 'Student Management System pipeline completed successfully!'
        }
        failure {
            echo 'Pipeline failed. Check the console output.'
        }
    }
}

        
