pipeline {
  agent any
  options { skipDefaultCheckout(true) }
  stages {
    stage('Checkout') {
      steps { deleteDir(); checkout scm }
    }
    stage('Build') {
      steps { sh 'mkdir -p dist && cp index.html dist/ && git rev-parse HEAD > dist/revision.txt' }
    }
    stage('Test') {
      steps { sh 'sh test.sh' }
    }
    stage('Package') {
      steps { sh 'tar -czf course.tar.gz -C dist . && tar -tzf course.tar.gz' }
    }
    stage('Archive') {
      steps { archiveArtifacts artifacts: 'course.tar.gz', fingerprint: true }
    }
  }
  post {
    success { echo 'Course package is ready' }
    failure { echo 'Check the first failed stage' }
  }
}
