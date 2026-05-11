FROM node:18
WORKDIR /node
COPY ./node/ .
RUN npm install
EXPOSE 3000
CMD ["node","app.js"]