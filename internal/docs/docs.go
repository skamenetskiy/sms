package docs

import (
	_ "embed"
)

//go:embed api.swagger.json
var Contents []byte
