## Prerequisites

- A virtual machine running Debian 13.
- To install Debian, follow the official Debian installation guide.
- `sudo` installed, with your user added to the `sudo` group.
- Docker installed on this machine, following the official Docker installation documentation.
- Your user added to the `docker` group, to run Docker without `sudo`.

To check that Docker is installed:

    docker -v

To check that the Docker service is running:

    sudo systemctl status docker

The expected state is `active (running)`.

## Files not included in the repository

The `.env` file and the `secrets` directory are ignored by Git. They must be recreated after cloning the repository.
