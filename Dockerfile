FROM node:16-alpine as builder
WORKDIR '/app'
COPY package.json .
RUN npm install 
COPY . .
RUN npm run build 
# care about /app/build

# start new step automatically
FROM nginx
# look at the documentaion of nginx
COPY --from=builder /app/build /usr/share/nginx/html 

# nginx runs automatically