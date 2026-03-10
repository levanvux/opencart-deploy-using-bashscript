#!/usr/bin/env bash
set -e

check_exist() {
  command -v "$1" >/dev/null 2>&1 || {
    echo "Err: $1 is not installed"
    exit 1
  }
}

echo "Check dependencies...."
check_exist docker
check_exist git
check_exist make

echo "Clone OpenCart repo...."
git clone https://github.com/opencart/opencart.git
cd opencart

echo "Init project...."
make init

echo "Build images...."
make build

echo "Start all services...."
make up

echo "================================================"
echo "Deploy completed! Available at: http://localhost"
echo "================================================"

