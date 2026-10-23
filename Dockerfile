FROM golang:1.27.2-alpine AS builder
WORKDIR /src

COPY go.mod go.sum ./
RUN go mod download

COPY . .
RUN CGO_ENABLED=0 GOOS=linux GOARCH=amd64 go build -trimpath -ldflags '-s -w' -o /out/claptrap-send .

FROM scratch
COPY --from=builder /out/claptrap-send /claptrap-send
ENTRYPOINT ["/claptrap-send"]
