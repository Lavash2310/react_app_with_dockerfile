FROM node:13-slim

WORKDIR /app

COPY package*.json ./

RUN addgroup --gid 1001 server && \
    adduser --uid 1001 --ingroup server --disabled-password --gecos "" client

RUN npm install && npm cache clean --force

COPY . .

RUN npm run build

RUN chown -R client:server /app

USER client

EXPOSE 3000

CMD [ "npm", "start" ]