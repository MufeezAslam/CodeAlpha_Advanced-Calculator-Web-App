# Use a small nginx static server to serve the built site
FROM node:20-alpine AS builder
WORKDIR /app
COPY package.json package-lock.json* ./
RUN npm ci
COPY . .
RUN npm run build

FROM nginx:alpine
COPY --from=builder /app/dist /usr/share/nginx/html
# Custom nginx config could be added here
EXPOSE 80
CMD ["nginx", "-g", "daemon off;"]