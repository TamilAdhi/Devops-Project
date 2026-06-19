# Use official Nginx image as the base — lightweight web server
FROM nginx:alpine

# Copy our website file into Nginx's default folder
COPY index.html /usr/share/nginx/html/index.html

# Document that this container listens on port 80
EXPOSE 80

# Nginx starts automatically — no CMD needed (base image handles it)
