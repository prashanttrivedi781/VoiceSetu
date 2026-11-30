FROM nginx:alpine
COPY index.html engine.js app.js /usr/share/nginx/html/
EXPOSE 80
