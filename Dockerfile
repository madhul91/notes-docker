FROM node:18

WORKDIR /app

# Install dependencies
COPY package*.json ./
RUN npm install

# Copy backend code
COPY . .

EXPOSE 5050

CMD ["node", "server.js"]