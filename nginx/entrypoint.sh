#!/bin/sh
set -e

# Рендерим конфиг nginx из Jinja2-шаблона
python3 -c "
import os
from jinja2 import Environment, FileSystemLoader

env = Environment(loader=FileSystemLoader('/templates'))
template = env.get_template('nginx.conf.j2')

# Все переменные окружения передаём в шаблон
config = template.render(**os.environ)

with open('/etc/nginx/nginx.conf', 'w') as f:
    f.write(config)
"

echo "Generated nginx config:"
cat /etc/nginx/nginx.conf

# Запускаем nginx
exec nginx -g 'daemon off;'