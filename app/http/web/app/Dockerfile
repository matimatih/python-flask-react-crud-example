FROM node:20-alpine AS build
WORKDIR /app
COPY package*.json ./
RUN npm install --legacy-peer-deps --no-audit --no-fund
COPY . .
ARG REACT_APP_API_URL=http://localhost:4433
ARG REACT_APP_OKTA_ISSUER=https://yourOktaDomain/oauth2/default
ARG REACT_APP_OKTA_CLIENT_ID=yourClientId
ENV REACT_APP_API_URL=$REACT_APP_API_URL
ENV REACT_APP_OKTA_ISSUER=$REACT_APP_OKTA_ISSUER
ENV REACT_APP_OKTA_CLIENT_ID=$REACT_APP_OKTA_CLIENT_ID
ENV NODE_OPTIONS=--openssl-legacy-provider
RUN npm run build

FROM nginx:1.27-alpine
COPY nginx.conf /etc/nginx/conf.d/default.conf
COPY --from=build /app/build /usr/share/nginx/html
EXPOSE 80
