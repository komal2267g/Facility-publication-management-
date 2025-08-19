# Use Nginx to serve static files
FROM nginx:alpine

# Set working dir inside container
WORKDIR /usr/share/nginx/html

# Remove default nginx index
RUN rm -rf ./*

# Copy project files into nginx container
COPY . .

# Expose port 80
EXPOSE 80

# Start Nginx
CMD ["nginx", "-g", "daemon off;"]
