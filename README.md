# DevOps Docker Task

## Student Information
Name: Iqra Junejo
Student ID: JUW36883
Course: DevOps

## Application Description
A simple static web page built with HTML, CSS, and JavaScript. It displays
the student's name, ID, course name, and a message confirming the app is
running inside a Docker container. A small script also shows the page-load
timestamp to prove the container is serving live content.

## Technologies Used
- Git
- GitHub
- Docker
- Docker Hub
- Jenkins
- HTML/CSS/JavaScript
- Nginx (Alpine)

## Dockerfile Explanation
- `FROM nginx:alpine` — uses a lightweight Nginx web server image as the base.
- `WORKDIR /usr/share/nginx/html` — sets the working directory to Nginx's default web root.
- `RUN rm -rf ./*` — clears Nginx's default sample page.
- `COPY . .` — copies the app's HTML/CSS/JS files into the image.
- `EXPOSE 80` — documents that the container listens on port 80.
- `CMD ["nginx", "-g", "daemon off;"]` — starts Nginx in the foreground so the container keeps running.

## Docker Commands
```
docker build -t <dockerhub-username>/devops-task:v1 .
docker images
docker run -d -p 3000:80 --name devops-task <dockerhub-username>/devops-task:v1
docker ps
docker logs devops-task
docker inspect devops-task
docker login
docker tag <dockerhub-username>/devops-task:v1 <dockerhub-username>/devops-task:v1
docker push <dockerhub-username>/devops-task:v1
docker rm -f devops-task
docker rmi <dockerhub-username>/devops-task:v1
docker pull <dockerhub-username>/devops-task:v1
docker run -d -p 3000:80 --name devops-task <dockerhub-username>/devops-task:v1
```

## Docker Hub
Docker Hub Repository: https://hub.docker.com/r/<dockerhub-username>/devops-task

## Jenkins CI/CD
A `Jenkinsfile` is included in this repo. It automates:
1. Checking out the source from GitHub
2. Building the Docker image
3. Logging in to Docker Hub (via stored Jenkins credentials)
4. Pushing the image (tagged with the Jenkins build number, plus `latest`)
5. Running the container as a smoke test

## How to Run
```
docker pull <dockerhub-username>/devops-task:v1
docker run -d -p 3000:80 --name devops-task <dockerhub-username>/devops-task:v1
```
Then open http://localhost:3000

## Screenshots
1. GitHub repository
2. Dockerfile
3. Docker image (`docker images`)
4. Running container (`docker ps`)
5. Application in browser
6. Docker Hub repository
7. Docker pull and run from Docker Hub
8. Jenkins pipeline run (console output / stage view)
