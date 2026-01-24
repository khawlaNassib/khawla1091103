
#!/bin/bash
set -e

# If script is not running as root, use sudo
SUDO=""
if [ "$(id -u)" -ne 0 ]; then
  SUDO="sudo"
fi

$SUDO systemctl restart httpd
$SUDO systemctl enable --now httpd
