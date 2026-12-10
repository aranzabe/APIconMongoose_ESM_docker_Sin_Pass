FROM node:24-alpine

WORKDIR /usr/src/app

COPY package*.json ./
RUN npm ci

COPY . .

EXPOSE 9090

ENV NODE_ENV=production

CMD ["node", "app/app.js"]
