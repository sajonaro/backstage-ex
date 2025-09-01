FROM node:18-bullseye-slim

# Install dependencies
RUN apt-get update && \
    apt-get install -y --no-install-recommends \
    python3 \
    python3-pip \
    build-essential \
    git \
    curl && \
    rm -rf /var/lib/apt/lists/*

# Create app directory
WORKDIR /app

# Install Backstage CLI globally
RUN npm install -g @backstage/cli@latest

# Create a new Backstage app with non-interactive mode
RUN echo "backstage-app" | npx @backstage/create-app@latest --skip-install backstage-app

# Copy the generated app
RUN cp -r backstage-app/* . && rm -rf backstage-app

# Enable Corepack for proper Yarn version management
RUN corepack enable

# Install dependencies
RUN yarn install

# Add Azure DevOps integration
RUN yarn --cwd packages/backend add @backstage-community/plugin-azure-devops-backend
RUN yarn --cwd packages/backend add @backstage/plugin-catalog-backend-module-azure

# Add missing backend packages
RUN yarn --cwd packages/backend add @backstage/plugin-events-backend
RUN yarn --cwd packages/backend add @backstage/plugin-catalog-backend-module-logs
RUN yarn --cwd packages/backend add @backstage/plugin-permission-backend
RUN yarn --cwd packages/backend add @backstage/plugin-permission-backend-module-allow-all-policy
RUN yarn --cwd packages/backend add @backstage/plugin-search-backend
RUN yarn --cwd packages/backend add @backstage/plugin-search-backend-module-pg
RUN yarn --cwd packages/backend add @backstage/plugin-search-backend-module-catalog
RUN yarn --cwd packages/backend add @backstage/plugin-search-backend-module-techdocs
RUN yarn --cwd packages/backend add @backstage/plugin-kubernetes-backend
RUN yarn --cwd packages/backend add @backstage/plugin-notifications-backend
RUN yarn --cwd packages/backend add @backstage/plugin-signals-backend

# Copy configuration files
COPY app-config.yaml ./app-config.yaml
COPY backend-index.ts ./packages/backend/src/index.ts

# Build the app
RUN yarn build:backend

# Expose ports
EXPOSE 3000 7007

# Start the application
CMD ["yarn", "start"]
