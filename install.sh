#!/bin/bash

# Gemini CLI Base - Installation Script
# This script sets up the boilerplate structure and files for the Gemini CLI Docker environment.

echo "🚀 Setting up Gemini CLI Base Environment..."

# 1. Create Directory Structure
echo "📁 Creating directories..."
mkdir -p .devcontainer
mkdir -p shared_data/project_data
mkdir -p shared_data/.gemini

# 2. Create Dockerfile
echo "🐳 Creating Dockerfile..."
cat > Dockerfile <<EOF
# Use an official Ubuntu image as a base
FROM ubuntu:latest

# Set environment variables for non-interactive installation
ENV DEBIAN_FRONTEND=noninteractive

# Update and install necessary packages
RUN apt-get update && apt-get install -y \
    curl \
    git \
    vim \
    # Node.js and npm will be installed separately via NodeSource
    && rm -rf /var/lib/apt/lists/*

# Install Node.js and npm using NodeSource (LTS version, e.g., 20.x)
# This provides more up-to-date versions than default Ubuntu repositories.
RUN curl -fsSL https://deb.nodesource.com/setup_20.x | bash - &&\
    apt-get install -y nodejs

# Install gemini-cli globally using npm
RUN npm install -g @google/gemini-cli

# Create a shared data directory accessible from root
RUN mkdir /project_data

# Set a working directory
WORKDIR /app

# Set a default command to run when the container starts
CMD ["bash"]
EOF

# 3. Create devcontainer.json
echo "🔧 Creating .devcontainer/devcontainer.json..."
# Note: Variables starting with $ are escaped to prevent expansion during script creation
cat > .devcontainer/devcontainer.json <<EOF
{
  "name": "Gemini CLI Base",
  "build": {
    "dockerfile": "../Dockerfile",
    "context": ".."
  },
  "mounts": [
    "source=${localWorkspaceFolder}/shared_data/project_data,target=/project_data,type=bind",
    "source=${localWorkspaceFolder}/shared_data/.gemini,target=/root/.gemini,type=bind"
  ],
  "customizations": {
    "vscode": {
      "settings": {},
      "extensions": [
        "ms-azuretools.vscode-docker"
      ]
    }
  },
  "remoteUser": "root"
}
EOF

# 4. Create shell_config.sh
echo "📜 Creating shell_config.sh..."
cat > shell_config.sh <<EOF
#!/bin/bash

# Load environment variables from .env file if it exists
if [ -f ./.env ]; then
  source ./.env
fi

# No specific PATH adjustments needed for npm global installs as npm usually handles it.
EOF
chmod +x shell_config.sh

# 5. Create .gitignore
echo "🙈 Creating .gitignore..."
cat > .gitignore <<EOF
.env
shared_data/.gemini/
!shared_data/.gemini/GEMINI.md
EOF

# 6. Create .env placeholder
if [ ! -f .env ]; then
    echo "🔑 Creating .env (placeholder)..."
    echo "GEMINI_API_KEY=YOUR_GEMINI_API_KEY_HERE" > .env
else
    echo "🔑 .env already exists, skipping..."
fi

# 7. Create GEMINI.md Template
echo "🧠 Creating GEMINI.md Template..."
if [ ! -f shared_data/.gemini/GEMINI.md ]; then
    cat > shared_data/.gemini/GEMINI.md <<EOF
# [Project Name] Context

## 1. Project Overview
<!-- Brief description of what this project does and its goals -->

## 2. Architecture & Structure
<!-- Key directories and files -->
- /project_data: Main workspace
- /root/.gemini: Extensions and context

## 3. Key Commands
<!-- Common commands used in this project -->

## 4. Coding Conventions
<!-- Style guides, patterns, and rules -->

## 5. Current Status
<!-- Active tasks and known issues -->
EOF
else
    echo "🧠 GEMINI.md already exists, skipping..."
fi

echo "✅ Setup Complete!"
echo "---------------------------------------------------"
echo "1. Edit .env and add your GEMINI_API_KEY."
echo "2. Edit shared_data/.gemini/GEMINI.md with your project context."
echo "3. Open this folder in VS Code."
echo "4. Run 'Dev Containers: Reopen in Container'."
echo "---------------------------------------------------"
