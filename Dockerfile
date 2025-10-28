# Use a Node.js base image suitable for Ionic development
FROM node:22-alpine AS build

# Set the working directory inside the container
WORKDIR /app

# Install ionic globally
RUN npm i -g @ionic/cli

# Copy package.json and package-lock.json (if present)
COPY package*.json /app/

# Install dependencies
RUN npm ci

# Copy the rest of your application code
COPY . .

# Expose the port where your Ionic app will run (default is 8100 for `ionic serve`)
# 35729 for live update
EXPOSE 8100 35729

# Command to run the Ionic development server
CMD ["ionic", "serve", "--host", "0.0.0.0", "port", "8100"]