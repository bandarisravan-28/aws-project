#!/bin/bash
set -e
APP_DIR=/var/www/aws-django-blog-cicd
chown -R ubuntu:www-data "$APP_DIR"
chmod -R 750 "$APP_DIR"
cd "$APP_DIR"
sudo -u ubuntu "$APP_DIR/venv/bin/python" manage.py migrate --noinput
sudo -u ubuntu "$APP_DIR/venv/bin/python" manage.py collectstatic --noinput

cat >/etc/systemd/system/blogapp.service <<'EOF'
[Unit]
Description=Django Blog Gunicorn Service
After=network.target

[Service]
User=ubuntu
Group=www-data
WorkingDirectory=/var/www/aws-django-blog-cicd
Environment=DJANGO_DEBUG=False
Environment=DJANGO_ALLOWED_HOSTS=*
ExecStart=/var/www/aws-django-blog-cicd/venv/bin/gunicorn blogproject.wsgi:application --bind 127.0.0.1:8000 --workers 2
Restart=always

[Install]
WantedBy=multi-user.target
EOF

cat >/etc/nginx/sites-available/blogapp <<'EOF'
server {
    listen 80 default_server;
    server_name _;
    location /static/ {
        alias /var/www/aws-django-blog-cicd/staticfiles/;
    }
    location / {
        proxy_pass http://127.0.0.1:8000;
        proxy_set_header Host $host;
        proxy_set_header X-Real-IP $remote_addr;
        proxy_set_header X-Forwarded-For $proxy_add_x_forwarded_for;
        proxy_set_header X-Forwarded-Proto $scheme;
    }
}
EOF

ln -sf /etc/nginx/sites-available/blogapp /etc/nginx/sites-enabled/blogapp
rm -f /etc/nginx/sites-enabled/default
nginx -t
systemctl daemon-reload
systemctl enable blogapp
systemctl enable nginx
