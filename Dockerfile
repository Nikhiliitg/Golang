# FROM golang:1.23 AS builder

# WORKDIR /app

# COPY . .

# RUN go mod tidy
# RUN CGO_ENABLED=0 GOOS=linux GOARCH=amd64 go build -o userapp

# FROM alpine:latest

# WORKDIR /app

# COPY --from=builder /app/userapp /app/

# EXPOSE 8080

# CMD ["./userapp"]

FROM golang:1.25 AS builder

WORKDIR /app

COPY go.mod go.sum ./
RUN go mod download

COPY . .

RUN CGO_ENABLED=0 GOOS=linux GOARCH=amd64 go build -o userapp

FROM alpine:3.20

WORKDIR /app

RUN adduser -D appuser
USER appuser

COPY --from=builder /app/userapp .

EXPOSE 8080

CMD ["./userapp"]

