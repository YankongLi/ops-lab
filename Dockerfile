# 第一阶段：构建
FROM golang:1.22-alpine AS builder
WORKDIR /app
COPY main.go .
RUN CGO_ENABLED=0 GOOS=linux go build -o app main.go

# 第二阶段：运行
FROM alpine:latest
WORKDIR /app
COPY --from=builder /app/app .
CMD ["./app"]
