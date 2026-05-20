up-discovery:
	docker compose --env-file .env.discovery up -d

down-discovery:
	docker compose --env-file .env.discovery down

logs:
	docker compose logs -f

# Uso: make create-user USER=admin PASSWORD=secreto
create-user:
	docker run --rm --entrypoint htpasswd httpd:2 -Bbn $(USER) $(PASSWORD) >> auth/htpasswd
