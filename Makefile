ENV_FILE = $(wildcard srcs/.env)
ifeq ($(ENV_FILE),)
$(error error, your .env is missing. read the DEV_DOC.md)
endif
include $(ENV_FILE)


all: dirs

dirs:
	mkdir -p /home/$(USER)/data/mariadb

.PHONY: all dirs
