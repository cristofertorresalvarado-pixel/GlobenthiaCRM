FROM node:20-alpine
WORKDIR /app
COPY apps/api/package.json ./apps/api/
RUN npm install --prefix ./apps/api --production
COPY . .
WORKDIR /app/apps/api
EXPOSE 4000
CMD ["node","src/index.js"]
