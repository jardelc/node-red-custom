FROM nodered/node-red:4.1

# Switch to root to install packages
USER root

# Install additional system dependencies if needed
# RUN apt-get update && apt-get install -y <package-name> && rm -rf /var/lib/apt/lists/*

# Switch back to node-red user
USER node-red

# Set working directory
WORKDIR /usr/src/node-red

# Install Node-RED contrib nodes
RUN npm install --no-audit --no-update-notifier --no-fund --only=production \
    node-red-dashboard \
    node-red-contrib-telegrambot \
    node-red-node-email \
    node-red-contrib-moment \
    node-red-contrib-home-assistant-websocket

# You can add more nodes by adding them to the list above
# Example:
# RUN npm install node-red-contrib-influxdb node-red-contrib-home-assistant-websocket

# Copy custom settings if you have any (optional)
# COPY settings.js /data/settings.js

# Expose Node-RED port
EXPOSE 1880

# The base image already has the correct CMD, so we don't need to specify it
