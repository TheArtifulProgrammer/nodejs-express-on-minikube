FROM node:18-alpine

# Create app directory
WORKDIR /usr/src/app

# Copy package files
COPY package*.json ./

# Install dependencies
RUN npm ci --only=production

# Copy application code
COPY index.js ./

# Expose port
EXPOSE 8080

# Run as non-root user for security
USER node

# Start application
CMD [ "node", "index.js" ]