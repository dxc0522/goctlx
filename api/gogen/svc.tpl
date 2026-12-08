// Code scaffolded by goctl. Safe to edit.


package svc

import (
    "database/sql"
	{{.configImport}}

	"github.com/gchhotels/pkgx/provide"
)

type ServiceContext struct {
	Config {{.config}}
	DB     *sql.DB
	{{.middleware}}
}

func NewServiceContext(c {{.config}}) (*ServiceContext, error) {
    db, err := provide.Mysql(c.Name, c.Mysql.DSN)
    if err != nil {
        return nil, err
    }

	return &ServiceContext{
		Config: c,
		DB: db,
		{{.middlewareAssignment}}
	}, nil
}
