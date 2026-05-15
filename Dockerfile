FROM node:18-alpine AS build
WORKDIR /app
COPY package*.json ./
RUN npm install
COPY . .
RUN npm run build

FROM nginx:alpine
COPY --from=build /app/dist /usr/share/nginx/html
RUN addgroup -S frontgroup && adduser -S frontuser -G frontgroup && \
    chown -R frontuser:frontgroup /usr/share/nginx/html && \
    chown -R frontuser:frontgroup /var/cache/nginx && \
    chown -R frontuser:frontgroup /var/log/nginx && \
    chown -R frontuser:frontgroup /etc/nginx/conf.d && \
    touch /var/run/nginx.pid && \
    chown -R frontuser:frontgroup /var/run/nginx.pid
USER frontuser
EXPOSE 80
CMD ["nginx", "-g", "daemon off;"]
