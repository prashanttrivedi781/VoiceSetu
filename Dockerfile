FROM node:22-alpine
WORKDIR /app
COPY index.html engine.js app.js upgrade.js server.js ./
USER node
EXPOSE 8080
CMD ["node","server.js"]
