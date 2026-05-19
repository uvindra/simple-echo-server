# Stage 1: Build the binary
FROM golang:1.25-alpine AS builder
WORKDIR /app


# Create a new user with UID 10014
#RUN addgroup -g 10014 choreo && \
#    adduser  --disabled-password  --no-create-home --uid 10014 --ingroup choreo choreouser

COPY . .
RUN CGO_ENABLED=0 GOOS=linux GOARCH=amd64 go build -o hello-world .

# Stage 2: Create a minimal production image
FROM --platform=linux/amd64 alpine:latest
WORKDIR /root/
COPY --from=builder /app/hello-world .

#USER 10014
CMD ["./hello-world"]

