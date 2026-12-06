# Developer Documentation

## Prerequisites

- A virtual machine running Debian 13.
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

## Build and launch

All commands are run from the root of the repository.

| Command      | Effect                                                                 |
|--------------|------------------------------------------------------------------------|
| `make`       | Creates the data directories, builds the images and starts the containers in the background. |
| `make down`  | Stops and removes the containers and the network. Images and data are kept. |
| `make clean` | Same as `make down`, and also removes the built images. Data is kept.  |

To check that the containers are running:

    docker ps

## Data persistence

Persistent data is stored on the host machine, outside the repository, in `/home/<login>/data/`, where `<login>` is the login of the user running `make`.

- `/home/<login>/data/mariadb`: MariaDB data, created by `make`.

The directory is mounted in the container through a named Docker volume. Data survives `make down` and `make clean`.
