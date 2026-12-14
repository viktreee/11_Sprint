FROM golang:1.26 AS builder
WORKDIR /src

COPY go.mod go.sum ./
RUN go mod download

COPY *.go ./
RUN CGO_ENABLED=0 go build -o /parcel-tracker .

FROM scratch
COPY --from=builder /parcel-tracker /parcel-tracker
USER 65532:65532
WORKDIR /app
COPY --chown=65532:65532 tracker.db ./
ENTRYPOINT ["/parcel-tracker"]
