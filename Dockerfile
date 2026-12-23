FROM nginx:alpine-slim

LABEL org.opencontainers.image.source=https://github.com/spnoobda/first-devops-project

COPY index.html /usr/share/nginx/html/index.html
