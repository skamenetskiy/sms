package handler

import (
	"context"
	"fmt"
	v1 "gappsvc/pkg/v1"
)

func (app *Handler) Hello(_ context.Context, req *v1.HelloRequest) (*v1.HelloResponse, error) {
	return &v1.HelloResponse{
		Message: fmt.Sprintf("Hello, %s!", req.GetName()),
	}, nil
}
