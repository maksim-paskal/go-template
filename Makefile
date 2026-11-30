.PHONY: test
test:
	./scripts/validate-license.sh
	go fmt ./cmd
	go mod tidy
	SOMEVAR=some-env-value go test --race ./cmd
	go run github.com/golangci/golangci-lint/v2/cmd/golangci-lint@v2.15.0 run -v
build:
	go run github.com/goreleaser/goreleaser/v2@v2.20.3 build --clean --skip=validate
run:
	go run --race ./cmd $(args)