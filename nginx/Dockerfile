FROM nginx:alpine

RUN apk add --no-cache python3 py3-pip && \
    pip3 install --break-system-packages jinja2

COPY templates/nginx.conf.j2 /templates/nginx.conf.j2
COPY entrypoint.sh /entrypoint.sh
RUN chmod +x /entrypoint.sh

ENTRYPOINT ["/entrypoint.sh"]