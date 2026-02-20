pipeline {
    agent any

    environment {
        DOCKER_IMAGE = "hello-cicd:latest"
        DOCKER_REGISTRY = "pratik3675/hello-cicd"
    }

    stages {
        stage('Checkout') {
            steps {
                git branch: 'main', url: 'https://github.com/pratik2989/hello-cicd.git'
            }
        }i

        stage('Build') {
            steps {
                sh 'mvn clean package'
            }
        }

        stage('Docker Build') {
            steps {
                sh 'docker build -t $DOCKER_IMAGE .'
            }
        }

        stage('Docker Push') {
            steps {
                withCredentials([usernamePassword(credentialsId: 'dockerhub', usernameVariable: 'USERNAME', passwordVariable: 'PASSWORD')]) {
                    sh 'echo $PASSWORD | docker login -u $USERNAME --password-stdin'
                    sh 'docker tag $DOCKER_IMAGE $DOCKER_REGISTRY'
                    sh 'docker push $DOCKER_REGISTRY'
                }
            }
        }

        stage('Deploy to EC2') {
            steps {
                sshagent(['ec2-ssh-key']) {
                    sh '''
                    ssh -o StrictHostKeyChecking=no ec2-user@54.167.189.165 "
                        docker pull $DOCKER_REGISTRY
                        docker rm -f hello-cicd || true
                        docker run -d -p 80:8080 --name hello-cicd $DOCKER_REGISTRY
                    "
                    '''
                }
            }
        }
    }
}i
