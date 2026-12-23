FROM node:22.23.4-alpine

#Set working directory
WORKDIR /opt/projects

#Copy package.json file
COPY ./package.json /opt/projects/package.json

#Build tools in case a canvas prebuilt binary is unavailable for musl
RUN apk add --no-cache build-base g++ pkgconfig python3 cairo-dev pango-dev jpeg-dev giflib-dev librsvg-dev

#Install node packages
RUN npm install --legacy-peer-deps --no-audit --no-fund
RUN npm install -g nodemon@2.0.20

#Copy all files 
COPY . /opt/projects

#Expose the application port
EXPOSE 5000

#Start the application
# CMD ["npm", "run", "dev"]
CMD ["node", "app.js"]