# Symfony Hello (Docker)

Petit projet Symfony minimal exposé sur `http://localhost:8000` (direct) ou via un reverse proxy Caddy sur `http://localhost:8080`.

## Prérequis

- Docker Desktop (Docker + Docker Compose)
- `make` (déjà présent sur macOS)

## Démarrage rapide (Make)

Construire l’image :

```bash
make docker-build
```

Lancer l’app (au premier démarrage, `composer install` est exécuté dans le conteneur) :

```bash
make docker-run
```

Puis ouvrir :

- `http://localhost:8000/` → affiche `Hello World`

Via Caddy (reverse proxy) :

- `http://localhost:8080/` → affiche `Hello World`

## Démarrage avec Docker Compose

Build des services :

```bash
make compose-build
```

Démarrer en arrière-plan :

```bash
make compose-up
```

Logs :

```bash
make compose-logs
```

Stopper :

```bash
make compose-down
```

## pgAdmin (data viz / admin Postgres)

pgAdmin est exposé sur : `http://localhost:5050`

- Login : `admin@local.test`
- Mot de passe : `admin`

Connexion à la base (dans l’UI pgAdmin → “Add New Server”) :

- Host name/address : `db`
- Port : `5432`
- Maintenance database : `app`
- Username : `app`
- Password : `app`

## Commandes utiles

- Shell dans le conteneur (si lancé via `docker-run`, le conteneur s’appelle `symfony-hello`) :

```bash
make docker-shell
```

- Voir les logs :

```bash
make docker-logs
```

## Notes

- Le `Dockerfile` lance `php -S 0.0.0.0:8000 -t public`.
- Le code est monté dans le conteneur via un volume (`.:/var/www/html`) pour un feedback immédiat.
- Une base Postgres est fournie via Docker Compose (service `db`).
- `DATABASE_URL` est définie dans `docker-compose.yml` (utile si tu ajoutes Doctrine plus tard).
- Accès Postgres depuis l’hôte : `localhost:5432` (user `app`, password `app`, db `app`).
