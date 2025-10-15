package main

import (
	"os"

	"gappsvc/internal/docs"
	"gappsvc/internal/handler"
	"gappsvc/pkg/v1"

	"github.com/kelseyhightower/envconfig"
	"github.com/skamenetskiy/gapp"
)

type config struct {
	GrpcAddress string `env:"GRPC_ADDRESS" envDefault:":50051"`
	HttpAddress string `env:"HTTP_ADDRESS" envDefault:":50080"`
}

func main() {
	var cfg config
	if err := envconfig.Process("GAPP", &cfg); err != nil {
		panic("failed to process config: " + err.Error())
	}

	app := gapp.New(
		gapp.WithDocs(docs.Contents),
		gapp.WithGrpcAddress(cfg.GrpcAddress),
		gapp.WithHttpAddress(cfg.HttpAddress),
	)

	svc := handler.New()

	v1.RegisterApiServer(app.GrpcServer(), svc)
	if err := v1.RegisterApiHandlerServer(app.Context(), app.GrpcGateway(), svc); err != nil {
		app.Logger().Error("failed to register service handler", "error", err)
		os.Exit(1)
	}

	app.Start()
}
