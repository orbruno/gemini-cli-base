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
