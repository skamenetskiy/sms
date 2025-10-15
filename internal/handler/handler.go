package handler

import v1 "gappsvc/pkg/v1"

func New() *Handler {
	return &Handler{}
}

type Handler struct {
	v1.UnimplementedApiServer
}
