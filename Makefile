.POSIX:

GO      = go
GOFLAGS =
SCDOC   = scdoc

.PHONY: all
all: build man ;

.PHONY: build
build:
	@ mkdir -p build/bin
	@ $(GO) build $(GOFLAGS) -o build/bin/dbx ./cmd/dbx

.PHONY: check
check:
	@ $(GO) fmt ./...
	@ $(GO) vet -fix ./...
	@ $(GO) test ./...

.PHONY: man
man: build/man/man1/dbx.1 ;

build/man/man1/dbx.1: man/dbx.1.scd
	@ mkdir -p $(@D)
	@ $(SCDOC) >$@ <man/dbx.1.scd
