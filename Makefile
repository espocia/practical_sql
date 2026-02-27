-include .env
export

PGPORT ?= 5432

.PHONY: spawn clean logs connect run help

help:
	@echo "Usage:"
	@echo "  make spawn   - Start PostgreSQL container and generate LSP config"
	@echo "  make clean   - Stop container and remove LSP config"
	@echo "  make logs    - Follow container logs"
	@echo "  make connect - Connect to PostgreSQL via psql"
	@echo "  make run FILE=path/to/file.sql - Execute a SQL file"

spawn:
	docker compose up -d
	@printf '%s\n' \
		'{' \
		'  "$$schema": "https://pg-language-server.com/0.21.0/schema.json",' \
		'  "db": {' \
		'    "host": "$(PGHOST)",' \
		'    "port": $(PGPORT),' \
		'    "username": "$(PGUSER)",' \
		'    "password": "$(PGPASSWORD)",' \
		'    "database": "$(PGDATABASE)",' \
		'    "connTimeoutSecs": 10,' \
		'    "allowStatementExecutionsAgainst": ["localhost/*"]' \
		'  }' \
		'}' > postgres-language-server.jsonc

clean:
	docker compose down
	rm -f postgres-language-server.jsonc

logs:
	docker compose logs -f

connect:
	psql

run:
ifndef FILE
	$(error Usage: make run FILE=path/to/file.sql)
endif
	psql -f "$(FILE)"
