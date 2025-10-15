localBin := $(shell pwd)/bin
bufBin := ${localBin}/buf
gitBranch ?= $(shell git branch 2> /dev/null | grep '*' | cut -f2 -d' ')
gitHash ?= $(shell git log --format="%h" -n 1 2> /dev/null)
buildTime := $(shell date +%FT%T%z)

ldFlags := -X 'github.com/skamenetskiy/gapp/info.branchName=$(gitBranch)' \
		   -X 'github.com/skamenetskiy/gapp/info.commitSHA=$(gitHash)' \
		   -X 'github.com/skamenetskiy/gapp/info.buildTime=$(buildTime)'

.PHONY: build
build:
	CGO_ENABLED=0 go build \
		-v \
		-ldflags "${ldFlags}" \
		-o ${localBin}/gappsvc \
		./internal/cmd

.PHONY: proto-deps
proto-deps:
	GOBIN="${localBin}" go install google.golang.org/protobuf/cmd/protoc-gen-go
	GOBIN="${localBin}" go install google.golang.org/grpc/cmd/protoc-gen-go-grpc
	GOBIN="${localBin}" go install github.com/grpc-ecosystem/grpc-gateway/v2/protoc-gen-grpc-gateway
	GOBIN="${localBin}" go install github.com/grpc-ecosystem/grpc-gateway/v2/protoc-gen-openapiv2
	GOBIN="${localBin}" go install github.com/bufbuild/buf/cmd/buf

.PHONY: proto
proto:
	PATH="${localBin}:$(PATH)" ${bufBin} generate \
		-v \
		--path=api/v1
