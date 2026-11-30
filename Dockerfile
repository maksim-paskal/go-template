FROM alpine:latest
COPY go-template /usr/local/bin/go-template
ENTRYPOINT [ "/usr/local/bin/go-template" ]
