## Builder stage
FROM golang:1.26 AS builder
WORKDIR /app
COPY . .
RUN if [ ! -f go.mod ]; then go mod init app && go mod tidy; fi
RUN CGO_ENABLED=0 GOOS=linux go build -o /app/server .

## Create minimal runtime image (alpine or scratch is even smaller than ubuntu)
FROM alpine:latest
WORKDIR /root
COPY --from=builder /app/server .

# Use CMD so the binary runs when the container starts, not during build
CMD ["./server"]