FROM alpine:latest

# Install bash and core utilities
RUN apk add --no-cache bash

# Set working directory
WORKDIR /app

# Copy project files
COPY . /app

# Make game engine executable
RUN chmod +x core/game_engine.sh

# Default command - run the game
CMD ["bash", "core/game_engine.sh"]

# Expose the web interface port if needed
# EXPOSE 3000

# For running the web interface:
# FROM node:alpine
# WORKDIR /app
# COPY . /app
# RUN npm install -g serve
# CMD ["npx", "serve", "."]