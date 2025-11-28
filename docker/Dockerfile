# Build stage
FROM node:20-alpine AS build

WORKDIR /usr/src/app

COPY app/package*.json ./
RUN npm install --only=production

COPY app ./app

# Production stage
FROM node:20-alpine

WORKDIR /usr/src/app

ENV NODE_ENV=production
ENV PORT=3000

COPY --from=build /usr/src/app/app ./app
COPY --from=build /usr/src/app/node_modules ./node_modules

EXPOSE 3000

CMD ["node", "app/src/index.js"]
