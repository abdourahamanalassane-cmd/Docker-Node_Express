FROM node:alpine

RUN adduser -S -G node -D app \
    && adduser -S -G node -h /home/usernode -D usernode

WORKDIR /app

COPY package*.json ./

RUN npm install

COPY . .

EXPOSE 3333
USER usernode

CMD ["npm", "start"]