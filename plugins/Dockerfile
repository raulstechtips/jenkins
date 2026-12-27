FROM jenkins/jenkins:2.580.3-jdk25@sha256:4d85f6cf5a8939647921564952d12a5a761f32a3bc520c2f4e5c3cafa7ea660f

COPY --chown=jenkins:jenkins plugins.lock.txt /usr/share/jenkins/ref/plugins.lock.txt

# Download at build time, never while the controller starts.
RUN jenkins-plugin-cli --plugin-file /usr/share/jenkins/ref/plugins.lock.txt --latest false
