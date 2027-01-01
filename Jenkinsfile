pipeline {
    agent any

    tools {
        maven "Maven-3.9.9"
    }

    stages {
        stage('Git Clone') {
            steps {
                git branch: 'main', url: 'https://github.com/benjaminpeter5581/01_products_api.git'
            }
        }
        stage('Maven Build') {
            steps {
                sh 'mvn clean package -DskipTests'
            }
        }
        stage('Docker Image') {
            steps {
                sh 'docker build -t benjaminpeter55/products_api .'
            }
        }
        stage('Docker Image push') {
            steps {
                withCredentials([string(credentialsId: 'docker_pwd', variable: 'docker_pwd')]) {
                    sh 'echo $docker_pwd | docker login -u benjaminpeter55 --password-stdin'
                    sh 'docker push benjaminpeter55/products_api'
                }
            }
        }
        stage('k8s deployment') {
            steps {
                sh 'kubectl apply -f Deployment.yml'
            }
        }
    }
}
