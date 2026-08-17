# Base image: lightweight web server that can serve static files
FROM nginx:alpine

# Set the working directory inside the container
WORKDIR /usr/share/nginx/html

# Remove nginx's default sample page
RUN rm -rf ./*

# Copy our app files into nginx's html folder
COPY . .

# Nginx listens on port 80 by default
EXPOSE 80

# nginx:alpine already has a CMD that starts the server, so we don't need
# to redeclare it — but making it explicit for the lab's requirement:
CMD ["nginx", "-g", "daemon off;"]
