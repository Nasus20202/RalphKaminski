FROM node:26.15.0-alpine@sha256:6316205c61940e2821a5baabed2268a84599ab9e14b220781104dcadc62eae84

WORKDIR /app

RUN apk add --no-cache ffmpeg

COPY *.json ./

RUN npm ci

COPY src ./src

CMD ["npm", "start"]

