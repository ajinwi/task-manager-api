#!/bin/bash

# 1. Check/Install Git and Docker
echo "Checking dependencies..."

if ! command -v git &> /dev/null; then
    echo "Git not found. Installing..."
    sudo apt update && sudo apt install -y git
fi

if ! command -v docker &> /dev/null; then
    echo "Docker not found. Installing..."
    sudo apt update && sudo apt install -y docker.io docker-compose
fi

# 2. Start and enable Docker service
echo "Starting Docker service..."
sudo systemctl start docker
sudo systemctl enable docker

# 3. Clone the project
# IMPORTANT: Replace the URL below with YOUR GitHub repo link once you create it
REPO_URL="https://github.com/ajinwi/task-manager-api.git" 
TARGET_DIR="$HOME/taskmanager-api"

if [ -d "$TARGET_DIR" ]; then
    echo "Directory already exists. Pulling latest changes..."
    cd "$TARGET_DIR" && git pull
else
    echo "Cloning repository..."
    git clone "$REPO_URL" "$TARGET_DIR"
    cd "$TARGET_DIR"
fi

# 4. Verify project files exist
echo "Verifying files..."
FILES=("package.json" "Dockerfile" "docker-compose.yml")

for file in "${FILES[@]}"; do
    if [ ! -f "$file" ]; then
        echo "Error: $file missing! Please ensure it is in the repo."
        exit 1
    fi
done

# 5. Build and start with Docker Compose
echo "Building and starting application..."
sudo docker-compose up -d --build

# 6. Success message
echo "------------------------------------------------"
echo "Task Complete"
echo "Application is accessible at: http://localhost:5500"
echo "------------------------------------------------"
