# Networks 

> [!tip]
> Run `docker compose up -d` command here first! So, all non-internal networks are set up.

All networks corresonding to one of the directory names above are created and managed here: 
- `management`
    - subnet: `172.20.10.0/24`
    - internal? No
- `applications`
    - subnet: `172.20.20.0/24`
    - internal? No
- `downloads`
    - subnet: `172.20.30.0/24`
    - internal? No

> If a network is internal with `internal` flag set to true (i.e. `internal: true`). This means that all outbound and inbound traffic are block. Only services in this network can communicate with each other.

I also have my VPN service and Ngnix Manager set up here. If you do not wished to the VPN service, you can remove it or change it to something else.

Ngnix Manager Config: 
- IP Address: `172.20.10.10`
- It is part of all networks listed above since it need to access services in each network so I can forward traffic to the correct backend for access.

> [!warning]
> Docker compose file does require at least one service to run. So, if you do remove the VPN service, there are some ways you can use to still set up the networks

## Creating a network

Here how to create a basic custom network in a compose file.
```yaml 
networks: 
    <key-name>: # Required, you choose, services will reference this
        name: <name_field> # OPTIONAL: if set, docker will create a network with the name "<name_field>", useful when external compose file need to reference this network with external: true. If omitted, docker will create a network with the name "<project_name>_<key-name>" where "<project_name>" is either the name of the compose project (if set) or current directory name.  
        driver: <network_driver> # OPTIONAL: docker defaults to bridge if not set. 
```
## Using an External Network 
To use an external network, you need to define it in the docker compose file under `networks` and set `external: true` for that specific network. This just tell docker that these networks were created outside this compose file either through an another external compose file or using the `docker network create` command, and you would like to connect to it. Otherwise, it will try to create the network with `directory_name_network_name` if `external: true` and `name` are not set. If `name` field is set but `external: true` is not, it may throw an error if a docker network name defined in `name` already exist. 
- Make sure the network `name` field match with the external network name or at least the name of key need to match if you omit the `name` field.
    - Services will reference the key to be placed in that external network not what is set in the `name` field but the `name` field is required and need to be set to reference the external network name if the name of key does not match the external network name. 

You would see some compose files showcasing this.

## Create `.env` file

Skip this if you are not using Netbird VPN. 

Create a `.env` file with the variable: 
```text
SETUP_KEY=<netbird-setup-key>
``` 
