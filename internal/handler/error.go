package handler

import (
	"context"
	v1 "gappsvc/pkg/v1"

	"google.golang.org/grpc/codes"
	"google.golang.org/grpc/status"
)

func (app *Handler) Errored(_ context.Context, _ *v1.ErroredRequest) (*v1.ErroredResponse, error) {
	return nil, status.Error(codes.Internal, "error response")
}
