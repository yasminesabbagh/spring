pipeline {
    agent any
    
    tools {
        maven 'Maven-3.6'
        jdk 'JDK-11'
    }
    
    stages {
        stage('Git Checkout') {
            steps {
                echo '========== Récupération du code =========='
                git branch: 'YasmineSABBAGH-5SIM1-G1',
                    url: 'https://github.com/yasminesabbagh/spring.git'
            }
        }
        
        stage('Clean & Compile') {
            steps {
                echo '========== Compilation =========='
                sh 'mvn clean compile'
            }
        }
        
        stage('Unit Tests') {
            steps {
                echo '========== Tests unitaires =========='
                sh 'mvn test'
            }
            post {
                always {
                    junit '**/target/surefire-reports/*.xml'
                }
            }
        }
        
        stage('Package') {
            steps {
                echo '========== Package =========='
                sh 'mvn package -DskipTests'
            }
            post {
                success {
                    archiveArtifacts artifacts: '**/target/*.jar', fingerprint: true
                }
            }
        }
        
        stage('Deploy to Nexus') {
            steps {
                echo '========== Déploiement Nexus =========='
                sh 'mvn deploy -DskipTests'
            }
        }
        
        stage('Build Docker Image') {
            steps {
                echo '========== Construction image Docker =========='
                script {
                    sh "docker build -t yasminesabbagh/spring-app:\${BUILD_ID} ."
                    sh "docker tag yasminesabbagh/spring-app:\${BUILD_ID} yasminesabbagh/spring-app:latest"
                }
            }
        }
        
        stage('Push to Docker Hub') {
            steps {
                echo '========== Push vers Docker Hub =========='
                script {
                    withCredentials([usernamePassword(credentialsId: 'dockerhub-credentials', 
                                                      usernameVariable: 'DOCKER_USER', 
                                                      passwordVariable: 'DOCKER_PASS')]) {
                        sh 'echo \$DOCKER_PASS | docker login -u \$DOCKER_USER --password-stdin'
                        sh "docker push yasminesabbagh/spring-app:\${BUILD_ID}"
                        sh "docker push yasminesabbagh/spring-app:latest"
                    }
                }
            }
        }
    }
    
    post {
        success {
            echo '========================================='
            echo '✅ PIPELINE RÉUSSI !'
            echo '========================================='
        }
        failure {
            echo '========================================='
            echo '❌ PIPELINE ÉCHOUÉ !'
            echo '========================================='
        }
        always {
            echo 'Nettoyage du workspace'
            cleanWs()
        }
    }
}
