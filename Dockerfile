# use golang to build
FROM golang:1.27-trixie as golang

WORKDIR /app

# install deps
COPY go.mod go.sum ./
RUN go mod download

# copy sause
COPY *.go ./
COPY cmd ./cmd
COPY recap ./recap

# build
RUN go build ./cmd/...

# use chrome headless for deployment image
FROM chromedp/headless-shell:160.0.8195.19

COPY --from=golang /app/decap /usr/local/bin/decap

ENTRYPOINT [ "decap" ]
