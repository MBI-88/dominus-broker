FROM golang:1.26-alpine3.23 as builder

WORKDIR /app
COPY . .

ARG GITHUB_TOKEN
ENV GOPRIVATE=github.com/MBI-88/*

RUN apk add --no-cache git

RUN git config --global url."https://x-access-token:${GITHUB_TOKEN}@github.com/".insteadOf "https://github.com/"

RUN go mod download && \
    CGO_ENABLED=0 GOOS=linux go build  -ldflags="-s -w" -o ./dominus cmd/api/main.go


FROM alpine:3.23.3 as deployment
WORKDIR /app

ENV APP_CONFIG=""
ENV PROD=false 
ENV BANNER=true 

RUN mkdir -p /etc/dominus/certs
COPY --from=builder /app/dominus ./dominus
COPY --from=builder /app/env ./env
COPY --from=builder /app/certs /etc/dominus/certs

RUN addgroup -S appgroup && adduser -S appuser -G appgroup && \
    chown appuser:appgroup /app

RUN apk add --no-cache dos2unix && dos2unix ./env/entrypoint.sh

USER appuser
EXPOSE 8000
EXPOSE 5000

CMD [ "sh", "-c", "./dominus -prod=${PROD} -banner=${BANNER}" ]
