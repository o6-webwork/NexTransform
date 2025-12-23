#!/bin/bash

# Script to create Docker image tar files for offline deployment
# This script saves the built Docker images to tar files in the tar-files directory

set -e  # Exit on any error

echo "Creating Docker image tar files for offline deployment..."

# Create tar-files directory if it doesn't exist
mkdir -p tar-files

# Build the Docker images first (if not already built)
echo "Building Docker images..."
docker compose build

# Tag images with clean project-service naming
echo "Tagging images with clean names..."
docker tag nextransform-nextransform-frontend:latest nextransform-frontend:latest
docker tag nextransform-nextransform-backend:latest nextransform-backend:latest

# Save images to tar files
echo "Saving frontend image to tar file..."
docker save nextransform-frontend:latest -o tar-files/nextransform-frontend.tar

echo "Saving backend image to tar file (this may take several minutes due to size)..."
docker save nextransform-backend:latest -o tar-files/nextransform-backend.tar

echo "Saving nginx image to tar file..."
docker save nginx:1.27.2-alpine -o tar-files/nginx-1.27.2-alpine.tar

# Display results
echo ""
echo "Tar files created successfully:"
ls -lh tar-files/

echo ""
echo "To use these tar files for offline deployment:"
echo "1. Copy the tar-files directory to your offline environment"
echo "2. Load the images with:"
echo "   docker load -i tar-files/nextransform-frontend.tar"
echo "   docker load -i tar-files/nextransform-backend.tar"
echo "   docker load -i tar-files/nginx-1.27.2-alpine.tar"
echo "3. Run with: docker compose -f docker-compose.offline.yml up -d"
echo ""
echo "Done!"