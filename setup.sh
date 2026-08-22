#!/usr/bin/env bash
#
# setup-lab.sh — Automate Lombard Lab Setup
# Usage: ./setup-lab.sh [path-to-lab.zip]

set -euo pipefail

# --- config ---
LAB_ZIP="${1:-lab.zip}"
LAB_DIR="lab"

# --- helpers ---
info()  { echo -e "\n\033[1;34m[*]\033[0m $*"; }
ok()    { echo -e "\033[1;32m[+]\033[0m $*"; }
err()   { echo -e "\033[1;31m[!]\033[0m $*" >&2; }

# --- must run with sudo privileges available ---
if [[ $EUID -ne 0 ]]; then
    err "This script needs root. Re-run with: sudo $0 $*"
    exit 1
fi

# --- 0. sanity check: zip exists ---
if [[ ! -f "$LAB_ZIP" ]]; then
    err "Lab archive '$LAB_ZIP' not found. Pass its path as the first argument:"
    err "  sudo $0 /path/to/lab.zip"
    exit 1
fi

# --- 1. install dependencies ---
info "Updating apt and installing dependencies..."
apt update -y
apt install -y \
    docker.io \
    unzip \
    docker-compose \
    composer \
    php-cli \
    php-mbstring \
    php-xml
apt-get install -y \
    ca-certificates \
    curl \
    gnupg \
    lsb-release
ok "Dependencies installed."

# --- 2. unzip the lab ---
if [[ -d "$LAB_DIR" ]]; then
    info "Directory '$LAB_DIR' already exists, skipping unzip."
else
    info "Unzipping $LAB_ZIP..."
    unzip -q "$LAB_ZIP"
    ok "Lab extracted."
fi

cd "$LAB_DIR"

# --- 3. verify docker + docker-compose ---
info "Verifying docker installation..."
docker --version
docker-compose --version
ok "Docker and docker-compose are available."

# --- ensure docker daemon is running ---
info "Ensuring docker service is running..."
systemctl enable --now docker 2>/dev/null || service docker start || true
ok "Docker service active."

# --- 4. install docker-specific (composer) dependencies ---
API_DIR="DVWA/vulnerabilities/api"
if [[ -d "$API_DIR" ]]; then
    info "Installing composer dependencies in $API_DIR..."
    pushd "$API_DIR" >/dev/null
    composer install --ignore-platform-reqs
    popd >/dev/null
    ok "Composer dependencies installed."
else
    err "Expected directory '$API_DIR' not found — check the lab structure."
    exit 1
fi

# --- 5. start the lab ---
info "Building and starting the lab containers..."
docker-compose up --build -d
ok "Lab is starting in the background."

# --- summary ---
info "Done."
echo "  sudo docker-compose ps        # check container status (run from ./$LAB_DIR)"
echo "  sudo docker-compose logs -f   # follow logs"
echo "  sudo docker-compose down      # stop the lab"
