#!/bin/bash
set -e

dnf install -y httpd || true
systemctl enable --now httpd
systemctl restart httpd

