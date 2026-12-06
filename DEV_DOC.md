# Developer Documentation

## Prerequisites

- A virtual machine running Debian 13. To install Debian, follow the official Debian installation guide.
- `sudo` installed, with your user added to the `sudo` group.
- `make` installed.
- Docker installed on this machine, following the official Docker installation documentation.
- Your user added to the `docker` group, to run Docker without `sudo`.

To check that Docker is installed:

    docker -v

To check that the Docker service is running:

    sudo systemctl status docker

The expected state is `active (running)`.

## Configuration files

The following are ignored by Git and must be recreated after cloning the repository:

- `srcs/.env`: environment variables.
- `secrets/`: directory at the root of the repository.

The Makefile stops with an error message if `srcs/.env` is missing.
