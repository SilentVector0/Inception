ENV_FILE = $(wildcard srcs/.env)
ifeq ($(ENV_FILE),)
$(error error, your .env is missing. read the DEV_DOC.md)
endif
include $(ENV_FILE)

#construction
all: dirs up

up:
	docker compose -f srcs/docker-compose.yml up --build -d

dirs:
	mkdir -p /home/$(USER)/data/mariadb
	mkdir -p /home/$(USER)/data/wordpress

#destruction
clean:
	docker compose -f srcs/docker-compose.yml down --rmi all

down:
	docker compose -f srcs/docker-compose.yml down

.PHONY: all dirs up clean down
