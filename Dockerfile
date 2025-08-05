FROM nginx:alpine
COPY logs/weather.log /usr/share/nginx/html/index.html
