FROM alpine:latest as builder

WORKDIR /build

RUN echo "<h1>Hello, World!</h1>" > index.html

FROM nginx:latest

COPY --from=builder /build/index.html /usr/share/nginx/html/index.html

RUN cat /usr/share/nginx/html/index.html
