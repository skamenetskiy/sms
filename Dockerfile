# Base image, used for both build and run
FROM golang:1.25-alpine AS base
LABEL authors="skamenetskiy"

# Install system dependencies
FROM base AS sysdepender
RUN apk add make
RUN apk add git

# Install application dependencies
FROM sysdepender AS depender
WORKDIR /app
ADD go.mod .
ADD go.sum .
RUN go mod download

# Build the application
FROM depender AS builder
ADD . .
RUN make build

# Initialize final image
FROM base
COPY --from=builder /app/bin/gappsvc /gappsvc
ENV LOG_LEVEL=error
CMD ["/gappsvc"]