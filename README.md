# Home Server Configuration

This repo contains all my Docker Compose files and other files used to set up my home server. This is a breakdown on how I organize them.

> [!note]
> This repo assumes all docker containers are managed under one host as no admin portal ports are exposed to the host. This provides some layers of security and isolation as no hosts outside of this one can access any critical backend services that are running internally (however, it can also be easily configured to expose ports to the host as all you need to do is to just expose it). Everything is integrated into one system and services’ access is resolved via internal Docker DNS using `docker network` (more on this later).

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

As mentioned previously above, I do not expose any docker ports (except for some such as http/https traffic port) to the host so everything is managed and resolved via internal Docker DNS. However, it is also really easy to expose the ports to the host so external management and access can be allowed.

The current docker network is structured or segmented as follow:
* `socket-proxy`
    * This is an internal network with the `internal` flag set to true. This means that all outbound and inbound traffic are block. Only services in this network can communicate with each other. 
    * Currently only portainer and the docker socket proxy are on this network. The docker socket proxy allow me to set permissions (e.g. only read access is allowed) on other services that uses this proxy to access the docker socket which is why this network is set to internal only. Currently, only portainer require access to the docker socket to read and manage the docker container, by default, the proxy does not grant write access via the docker socket for any services including portainer. 
* `management` 
    * Portainer and Ngnix Manager is on this network
* `applications`
    * Ngnix Manager is on this network since it need to access the applica
    * All my app backend services such as jellyfin and immich 

> Yes, you can have one service be in multiple networks

Because no backend ports (e.g. admin portal port) are exposed, accessing them is a bit different: 
* If you have a VPN service such as Netbird or Pangolin, you can install them on the docker compose stack as a gateway and access the service via internal docker ip-address that docker assign to each service. For example, if portainer admin UI is on `172.20.10.1` then accessing it would be `172.20.10.1:9000` (Note: 9000 is the default http port for portainer admin UI, while 9443 is the default https port for portainer admin UI)
    * Make sure the VPN is part of all the docker networks you want to have access to.
* If using a local reverse proxy manager that is on the same docker host, make sure the local reverse proxy is part of the docker network where you want to access the service.
    * You can then directly map `subdomain.mydomain` to `<service-name>:port` since all docker services name are unique within a docker network (or network segment), so docker DNS just map each service to their IP address.
        * Using portainer as an example again, in our local reverse proxy we can map `portainer.home.arpa` to `portainer:9000` or `172.20.10.1:9000`
    * Note: using this approach may need to temporary expose the port to the host for the reverse proxy manager so you can set it up. After you set up the domain for the local reverse proxy manager, you remove the exposure or keep it expose (up to you).

> If a service is part of multiple docker networks it will have multiple ip addresses, in that case it does not matter which one you use. 

> [!tip]
> If using the local reverse proxy, you would need to configure a DNS server (or resolver) that points domain lookup to the host ip (Yes, the actual host ip) where the local reverse proxy is hosted so that the proxy can forward the request/traffic to the correct backend service.
>
> Example:
> - DNS server points the local domain lookup for the local domain `portainer.home.arpa` to the host ip address `192.168.1.200` where the proxy is hosted. So, DNS server responds with the host ip address.
> - Client connects to `192.168.1.200` on port 80 (http) or port 443 (https) and contacts the reverse proxy to forward the domain to the correct backend service for local access (or remote access if accessing it remotely, e.g. VPN)  


To list all docker network(s):
```sh 
docker network ls
```

To inspect a docker network: 
```sh 
docker network inspect <network-name>
```

## Automated Docker Deployment Script

The script follows a rigid structure and have some assumptions: 
- You are deploying from a clean repo that is you have not yet deploy anything within this repo project yet. The script should not interfere with any containers that were deploy outside this repo project assuming that there are no overlaps. 
- You have set up all the environment variables as needed. 
- All docker compose files live under subdirectories within the `docker/` project directory. 
- The network compose file live under `docker/` project as that need to be run first to set up all the networks.
 

```sh 
chmod +x deploy_docker_script.sh
./deploy_docker_script.sh
```
