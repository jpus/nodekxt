FROM node:alpine3.22

WORKDIR /app

COPY package*.json ./
RUN npm install --only=production

COPY . .

EXPOSE 3000

RUN apk add --no-cache openssl curl gcompat bash &&\
        chmod +x index.js web

CMD ["node", "index.js"]
