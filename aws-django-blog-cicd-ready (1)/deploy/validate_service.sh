#!/bin/bash
set -e
systemctl is-active --quiet blogapp
systemctl is-active --quiet nginx
curl --fail --silent http://127.0.0.1/ >/dev/null
