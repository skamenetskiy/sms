# gApp application template

This is a base application template, based on [gApp](https://github.com/skamenetskiy/gapp).

## Quickstart

Go ahead and edit files [internal](internal) for your needs.

## Code structure

- [api](api) - contains the protobuf declaration files
- [internal](internal) - contains application files
- [internal/cmd](internal/cmd) - main entrypoint
- [internal/docs](internal/docs) - generated swagger files
- [internal/handler](internal/handler) - implementation of api service
- [pkg](pkg) - contains generated api files and third party libraries for protobuf

## Commands

The application uses `make` to run commands.

### `make build`

Build application binary to `bin/gappsvc`.

### `make proto-deps`

Install dependencies to compile protobuf files.

### `make proto`

Compile protobuf files.

## Common (builtin) handlers

| Path       | Description               |
|------------|---------------------------|
| `/docs`    | Serves swagged docs       |
| `/metrics` | Serves prometheus metrics |
| `/info`    | Serves build info (json)  |

## Environment variables

| Name                | Default  | Description                  |
|---------------------|----------|------------------------------|
| `GAPP_LOG_LEVEL`    | `error`  | Log level of the application |
| `GAPP_GRPC_ADDRESS` | `:50051` | Application GRPC address     |
| `GAPP_HTTP_ADDRESS` | `:50080` | Application HTTP address     |
