FROM golang:1.23 AS builder

WORKDIR /app

COPY go.mod go.sum ./

COPY . .

RUN go mod download

RUN CGO_ENABLED=0 GOOS=linux GOARCH=amd64 go build -o parcel_tracker

FROM alpine:latest

WORKDIR /app/

COPY --from=builder /app/parcel_tracker .

VOLUME ["/app/data"]

CMD ["./parcel_tracker"]