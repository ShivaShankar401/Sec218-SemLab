# Use official Node.js image
FROM node:18

# Create app directory
WORKDIR /app

# Copy package.json files
COPY package*.json ./

# Install dependencies
RUN npm install

# Copy source code
COPY . .

# Expose backend port (change if needed)
EXPOSE 8081

# Start the backend
CMD ["npm", "start"]
