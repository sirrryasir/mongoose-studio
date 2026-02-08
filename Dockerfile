# Stage 1: Build UI with Node.js
FROM node:20-slim AS ui-builder
WORKDIR /app/ui
COPY ui/package*.json ./
RUN npm install
COPY ui/ .
ENV NEXT_TELEMETRY_DISABLED=1
RUN npm run build

# Stage 2: Runtime & CLI Build
FROM node:20-slim AS runner
WORKDIR /app

# Copy root dependencies
COPY package*.json ./
RUN npm install

# Copy source code
COPY . .

# Copy built UI from Stage 1
COPY --from=ui-builder /app/ui/out ./dist/ui

# Build the CLI/Server (using tsup as configured in package.json)
RUN npm run clean && npx tsup

# Expose single port for unified build
EXPOSE 5555

# Production environment
ENV NODE_ENV=production

# Run the compiled binary
CMD ["node", "dist/index.js"]
