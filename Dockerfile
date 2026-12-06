# Use lightweight Nginx Alpine image
FROM nginx:alpine

# Remove default Nginx static files
RUN rm -rf /usr/share/nginx/html/*

# Copy website files into the Nginx web root
COPY index.html /usr/share/nginx/html/
COPY qr-card.html /usr/share/nginx/html/

# Expose port 80
EXPOSE 80

# Start Nginx in the foreground
CMD ["nginx", "-g", "daemon off;"]

