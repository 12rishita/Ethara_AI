FROM node:22-slim

WORKDIR /app

COPY package*.json ./
RUN npm install --omit=dev

COPY frontend/package*.json ./frontend/
RUN npm --prefix frontend install

COPY . .
RUN npm run frontend:build

ENV PORT=8000
EXPOSE 8000

CMD ["npm", "start"]
