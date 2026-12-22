pipeline {
  // One agent (one executor) for the whole build: no node() blocks inside the stages
  agent {
    node { label 'docker' }
  }

  environment {
    IMAGE_NAME = "eeacms/insitu-backend"
    GIT_NAME = "insitu-backend"
    SONARQUBE_TAG = 'insitu.copernicus.eu'
    SONARQUBE_TAG_DEMO = ''
    // devel image built from develop/ and pushed as :latest on master; empty: none
    DEVEL_IMAGE = ''
  }

  parameters {
    string(defaultValue: '', description: 'Run tests with GIT_BRANCH env enabled', name: 'TARGET_BRANCH')
  }

  stages {
    stage('Build & Test & Push') {
      environment {
        // Unique per build (job + branch + build number), so concurrent builds never share an image name
        TAG = BUILD_TAG.toLowerCase()
      }
      steps {
        script {
          // Final tag: git tag on tag builds, 'latest' on master, nothing to push otherwise
          def pushTag = ''
          if (env.TAG_NAME) {
            pushTag = env.TAG_NAME
          } else if (env.BRANCH_NAME == 'master') {
            pushTag = 'latest'
          }
          env.PUSH_TAG = pushTag
          // Everything runs inside withRegistry: buildx keeps builders in DOCKER_CONFIG,
          // which withRegistry may point to a temporary directory.
          docker.withRegistry('', 'eeajenkins') {
            try {
              // A new, empty builder per build: no stale cache and no clash with
              // concurrent builds on the node.
              sh '''
                docker buildx create --name ${TAG} --driver docker-container
                docker buildx build --builder ${TAG} --pull \
                  --platform linux/amd64 \
                  -t ${IMAGE_NAME}:${TAG} --load .
              '''
              // Fails the stage (and skips the push below) if tests fail
              sh '''./test/run.sh ${IMAGE_NAME}:${TAG}'''
              if (pushTag) {
                // Same builder: amd64 comes from its cache, so the pushed amd64 image is
                // the tested one; only arm64 is built here. One multi-arch tag.
                // arm64 emulation (QEMU) is registered by the agent (eeacms/jenkins-slave-dind >= 29.6-1258-3).
                sh '''
                  docker buildx build --builder ${TAG} \
                    --platform linux/amd64,linux/arm64 \
                    -t ${IMAGE_NAME}:${PUSH_TAG} --push .
                '''
                if (pushTag == 'latest' && env.DEVEL_IMAGE) {
                  // develop/Dockerfile builds FROM ${IMAGE_NAME}:latest: the multi-arch image just pushed
                  sh '''
                    docker buildx build --builder ${TAG} --pull \
                      --platform linux/amd64,linux/arm64 \
                      -t ${DEVEL_IMAGE}:latest --push develop/
                  '''
                }
              }
            } finally {
              sh script: "docker buildx rm ${TAG}", returnStatus: true
              sh script: "docker rmi ${IMAGE_NAME}:${TAG}", returnStatus: true
            }
          }
        }
      }
    }

    stage('Release on tag creation') {
      when {
        buildingTag()
      }
      steps {
        withCredentials([string(credentialsId: 'eea-jenkins-token', variable: 'GITHUB_TOKEN'), string(credentialsId: "${env.GIT_NAME}-trigger", variable: 'TRIGGER_MAIN_URL'), usernamePassword(credentialsId: 'jekinsdockerhub', usernameVariable: 'DOCKERHUB_USER', passwordVariable: 'DOCKERHUB_PASS')]) { //betterleaks:allow
          sh '''docker pull eeacms/gitflow; docker run -i --rm --name="$BUILD_TAG" -e GIT_BRANCH="$BRANCH_NAME" -e GIT_NAME="$GIT_NAME" -e DOCKERHUB_REPO="$IMAGE_NAME" -e GIT_TOKEN="$GITHUB_TOKEN" -e DOCKERHUB_USER="$DOCKERHUB_USER" -e DOCKERHUB_PASS="$DOCKERHUB_PASS" -e TRIGGER_MAIN_URL="$TRIGGER_MAIN_URL" -e DEPENDENT_DOCKERFILE_URL="" -e GITFLOW_BEHAVIOR="RUN_ON_TAG" eeacms/gitflow'''
        }
      }
    }

    stage('Update SonarQube Tags: Prod') {
      when {
        not {
          environment name: 'SONARQUBE_TAG', value: ''
        }
        buildingTag()
      }
      steps {
        withSonarQubeEnv('Sonarqube') {
          withCredentials([string(credentialsId: 'eea-jenkins-token', variable: 'GIT_TOKEN')]) {
            sh '''docker pull eeacms/gitflow'''
            sh '''docker run -i --rm --name="${BUILD_TAG}-sonar" -e GIT_NAME=${GIT_NAME} -e GIT_BRANCH="$BRANCH_NAME" -e GIT_TOKEN="${GIT_TOKEN}" -e SONARQUBE_TAG=${SONARQUBE_TAG} -e SONARQUBE_TOKEN=${SONAR_AUTH_TOKEN} -e SONAR_HOST_URL=${SONAR_HOST_URL} eeacms/gitflow /update_sonarqube_tags_backend.sh'''
          }
        }
      }
    }

    stage('Update SonarQube Tags: Demo') {
      when {
        not {
          environment name: 'SONARQUBE_TAG_DEMO', value: ''
        }
        buildingTag()
      }
      steps {
        withSonarQubeEnv('Sonarqube') {
          withCredentials([string(credentialsId: 'eea-jenkins-token', variable: 'GIT_TOKEN')]) {
            sh '''docker pull eeacms/gitflow'''
            sh '''docker run -i --rm --name="${BUILD_TAG}-sonar" -e GIT_NAME=${GIT_NAME} -e GIT_BRANCH="$BRANCH_NAME" -e GIT_TOKEN="${GIT_TOKEN}" -e SONARQUBE_TAG=${SONARQUBE_TAG_DEMO} -e SONARQUBE_TOKEN=${SONAR_AUTH_TOKEN} -e SONAR_HOST_URL=${SONAR_HOST_URL} eeacms/gitflow /update_sonarqube_tags_backend.sh'''
          }
        }
      }
    }
  }

  post {
    always {
      cleanWs(cleanWhenAborted: true, cleanWhenFailure: true, cleanWhenNotBuilt: true, cleanWhenSuccess: true, cleanWhenUnstable: true, deleteDirs: true)
    }
    changed {
      script {
        def details = """<h1>${env.JOB_NAME} - Build #${env.BUILD_NUMBER} - ${currentBuild.currentResult}</h1>
                         <p>Check console output at <a href="${env.BUILD_URL}/display/redirect">${env.JOB_BASE_NAME} - #${env.BUILD_NUMBER}</a></p>
                      """
        emailext(
        subject: '$DEFAULT_SUBJECT',
        body: details,
        attachLog: true,
        compressLog: true,
        recipientProviders: [[$class: 'DevelopersRecipientProvider'], [$class: 'CulpritsRecipientProvider']]
        )
      }
    }
  }
}
