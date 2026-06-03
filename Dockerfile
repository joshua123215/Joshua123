FROM node:22-alpine AS build

# Set working directory
WORKDIR /app

# Install dependencies
COPY package.json package-lock.json* ./
RUN npm install

# Copy source files
COPY . .

# Build the application
RUN npm run build

# Production stage
FROM node:22-alpine

WORKDIR /app

# Install serve globally to static file serving
RUN npm install -g serve

# Copy built assets from the build stage
COPY --from=build /app/dist ./dist

# Start the server, listening on the PORT environment variable provided by Cloud Run
CMD ["sh", "-c", "serve -s dist -l tcp://0.0.0.0:${PORT:-8080}"]
