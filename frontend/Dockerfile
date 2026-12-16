# ------Build stage --------
FROM node:24-alpine3.24 AS builder

WORKDIR /app

COPY package-lock.json package.json* ./

RUN npm ci && npm cache clean --force

COPY . .

RUN npm run build


# -------- Final Stage -----------
FROM nginx:stable-alpine3.24 AS production

RUN sed -i -E 's#pid[[:space:]]+/run/nginx\.pid;#pid /tmp/nginx.pid;#' /etc/nginx/nginx.conf

RUN rm -rf /etc/nginx/conf.d/default.conf /usr/share/nginx/html/*

COPY nginx.conf /etc/nginx/conf.d/default.conf

COPY --from=builder /app/dist /usr/share/nginx/html

RUN chown -R nginx:nginx /usr/share/nginx/html && \
    chown -R nginx:nginx /var/cache/nginx && \
    chown -R nginx:nginx /var/log/nginx

USER nginx

EXPOSE 8080

CMD ["nginx", "-g", "daemon off;"]