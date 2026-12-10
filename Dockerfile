# Test runner image: `npm run test:docker`
FROM node:24-slim

# git is needed by `aunty create` (git init in generated projects)
RUN apt-get update \
  && apt-get install -y --no-install-recommends git ca-certificates \
  && rm -rf /var/lib/apt/lists/*

WORKDIR /app

COPY package.json package-lock.json ./
RUN npm ci --no-audit --no-fund

COPY . .

CMD ["npm", "test"]
