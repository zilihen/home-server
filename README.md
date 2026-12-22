# Home Server Configuration

This repo contains all my Docker Compose files and other files used to set up my home server. This is a breakdown on how I organize them.

> [!note]
> This repo assumes all docker containers are managed under one host as no admin portal ports are exposed to the host. This provides some layers of security and isolation as no hosts outside of this one can access any critical services that are running internally (however, it can also be easily configured to expose ports to the host as all you need to do is to just expose it). Everything is integrated into one system and services’ access is resolved via internal Docker DNS using `docker network` (more on this later).

## Prerequisite

You would need Docker installed.

```sh
curl -fsSL https://get.docker.com -o get-docker.sh
sudo sh ./get-docker.sh
```

> [!tip]
> Preview the script before running it if you wish to.
>
> `sudo sh ./get-docker.sh --dry-run`

## Structure 

This is the current structure of this repo
* `docker/` - All docker compose files live here
  * `management/` - any services that help me manage all docker containers and other docker services are here
  * `applications` - where all my backend application services such as immich, jellyfin, etc lives

## Docker Network

As mentioned previously above, I do not expose any docker ports to the host so everything manage internally via `docker network`. 


