FROM golang:1.24-alpine3.22 AS builder

WORKDIR /app
COPY . .
RUN CGO_ENABLED=0 go build  -o server cmd/main.go

FROM alpine:3.22

WORKDIR /app
COPY --from=builder /app/server .

EXPOSE 8090

ENTRYPOINT ["./server", "serve", "--http", "0.0.0.0:8090"]