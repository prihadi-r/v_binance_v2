SHELL := /bin/bash
.DEFAULT_GOAL := help
.PHONY: help setup init up down restart logs ps health verify backup upgrade shell psql

help: ## Tampilkan daftar target
	@grep -E '^[a-zA-Z_-]+:.*?## .*$$' $(MAKEFILE_LIST) | awk 'BEGIN {FS = ":.*?## "}; {printf "  \033[36m%-10s\033[0m %s\n", $$1, $$2}'

setup: ## Muat image, buat .env, jalankan container
	./scripts/setup.sh

init: ## Buat database dan pasang modul v_binance
	./scripts/init.sh

up: ## Nyalakan stack
	docker compose up -d

down: ## Hentikan stack (data tetap)
	docker compose down

restart: ## Restart container web
	docker compose restart web

logs: ## Ikuti log web
	docker compose logs -f --tail=100 web

ps: ## Status container
	docker compose ps

health: ## Cek kesehatan stack
	./scripts/healthcheck.sh

verify: ## Buktikan image tidak memuat .py/.pyc
	./scripts/verify-image.sh

backup: ## Dump database + filestore ke ./backups
	./scripts/backup.sh

upgrade: ## Backup lalu upgrade modul
	./scripts/upgrade.sh

shell: ## Odoo shell
	@set -a; . ./.env; set +a; docker compose run --rm -T web odoo shell -d $$DB_NAME --no-http

psql: ## Prompt PostgreSQL
	@set -a; . ./.env; set +a; docker compose exec db psql -U $$DB_USER -d $$DB_NAME
