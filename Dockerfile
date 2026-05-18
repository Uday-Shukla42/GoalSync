FROM nginx:alpine

# Copy the single-page application
COPY index.html /usr/share/nginx/html/index.html

# Copy custom nginx config for SPA routing
COPY nginx.conf /etc/nginx/conf.d/default.conf

EXPOSE 80

CMD ["nginx", "-g", "daemon off;"]
