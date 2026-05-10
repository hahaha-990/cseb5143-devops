# Use official Node.js base image (lightweight alpine version)
FROM node:18-alpine

# Set working directory inside container
WORKDIR /app

# Copy package files first (for better Docker layer caching)
COPY package*.json ./

# Install dependencies
RUN npm install --production

# Copy the rest of the application source code
COPY . .

# Expose application port
EXPOSE 3000

# Command to run the application
CMD ["node", "app.js"]
