#!/bin/bash
set -e
systemctl restart blogapp
systemctl restart nginx
