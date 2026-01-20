.DEFAULT_GOAL := help



IMAGE ?= symfony-hello
CONTAINER ?= symfony-hello
CONTEXT ?= .
PORT ?= 8000
HOST_PORT ?= 8000

.PHONY: help docker-build docker-run docker-stop docker-rm docker-logs docker-shell \
	compose-up compose-down compose-restart compose-ps compose-logs compose-build

help: ## Liste les commandes disponibles
	@awk 'BEGIN {FS = ":.*##"; printf "Usage:\n  make <cible>\n\nCibles:\n"} /^[a-zA-Z0-9_.-]+:.*##/ {printf "  %-20s %s\n", $$1, $$2}' $(MAKEFILE_LIST)

docker-build: ## Construit l'image Docker locale
	docker build -t $(IMAGE) $(CONTEXT)

docker-run: ## Lance le conteneur en mode foreground
	docker run --rm -p $(HOST_PORT):$(PORT) -v $(CURDIR):/var/www/html --name $(CONTAINER) $(IMAGE)

docker-stop: ## Stoppe le conteneur
	docker stop $(CONTAINER)

docker-rm: ## Supprime le conteneur
	docker rm $(CONTAINER)

docker-logs: ## Affiche les logs du conteneur
	docker logs -f $(CONTAINER)

docker-shell: ## Ouvre un shell dans le conteneur
	docker exec -it $(CONTAINER) sh

compose-up: ## Lance docker compose en arrière-plan
	docker compose up -d

compose-down: ## Arrête et supprime les services docker compose
	docker compose down

compose-restart: ## Redémarre les services docker compose
	docker compose restart

compose-ps: ## Liste les services docker compose
	docker compose ps

compose-logs: ## Affiche les logs docker compose
	docker compose logs -f

compose-build: ## Reconstruit les images docker compose
	docker compose build
