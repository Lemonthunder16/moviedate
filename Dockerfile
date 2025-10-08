# Use lightweight NGINX image
FROM nginx:alpine

# Remove default files
RUN rm -rf /usr/share/nginx/html/*

# Copy your webpage and poster into the NGINX web directory
COPY index.html /usr/share/nginx/html/
COPY poster.jpeg /usr/share/nginx/html/

# Expose port 80 (HTTP)
EXPOSE 80

# Start NGINX web server
CMD ["nginx", "-g", "daemon off;"]
