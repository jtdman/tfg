#!/bin/bash

# Deployment script for The French Group website
# Usage: ./deploy.sh [production|staging]

ENV=${1:-production}
REMOTE_USER="your-username"
REMOTE_HOST="your-hetzner-vps-ip"
REMOTE_PATH="/var/www/thefrenchgroup.com"

echo "🚀 Deploying The French Group website to $ENV..."

# Build steps (if needed in the future)
echo "📦 Preparing files..."

# Create deployment directory if it doesn't exist
ssh $REMOTE_USER@$REMOTE_HOST "mkdir -p $REMOTE_PATH"

# Copy files to server
echo "📤 Uploading files to server..."
rsync -avz --delete \
    --exclude='.git' \
    --exclude='node_modules' \
    --exclude='deploy.sh' \
    --exclude='nginx.conf' \
    --exclude='README.md' \
    --exclude='.DS_Store' \
    ./ $REMOTE_USER@$REMOTE_HOST:$REMOTE_PATH/

# Set proper permissions
echo "🔒 Setting permissions..."
ssh $REMOTE_USER@$REMOTE_HOST "
    sudo chown -R www-data:www-data $REMOTE_PATH
    sudo chmod -R 755 $REMOTE_PATH
"

# Reload nginx
echo "🔄 Reloading nginx..."
ssh $REMOTE_USER@$REMOTE_HOST "sudo nginx -t && sudo systemctl reload nginx"

echo "✅ Deployment complete!"
echo "🌐 Visit https://thefrenchgroup.com to see your site"