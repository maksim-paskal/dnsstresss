FROM golang:1.25-alpine AS builder
WORKDIR /app
COPY . .
RUN go build -o dnsstresss .

FROM alpine:latest
COPY --from=builder /app/dnsstresss /usr/local/bin/dnsstresss
ENTRYPOINT [ "/usr/local/bin/dnsstresss" ]