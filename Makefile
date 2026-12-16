ci:
	COMPOSE_PROJECT_NAME=blog-test docker compose -f docker-compose.yml up --abort-on-container-exit --exit-code-from app; \
	CODE=$$?; \
	COMPOSE_PROJECT_NAME=blog-test docker compose -f docker-compose.yml down -v; \
	exit $$CODE