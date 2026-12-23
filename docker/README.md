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

I also have my VPN service set up here. If you do not wished to use this service, you can remove it or change it to something else. 

> [!warning]
> Docker compose file does require at least one service to run. So, if you do remove the VPN service, there are some ways you can use to still set up the networks:
> - Create a dummy service 
> - Set an actual service
> - Manage the network somewhere else
> - Manually create the docker networks using the `docker network create` command

## Creating a network

Here how to create a basic network in a compose file.
```yaml 
networks: 
    <key-name>: # Required, you choose, services will reference this
        name: <name_field> # OPTIONAL: if set, docker will create a network with the name "<name_field>", useful when external compose file need to reference this network with external: true. If omitted, docker will create a network with the name "<project_name>_<key-name>" where "<project_name>" is either the name of the compose project (if set) or current directory name.  
        driver: <network_driver> # OPTIONAL: docker defaults to bridge if not set. 
```

## Create `.env` file

Skip this if you are not using Netbird VPN. 

Create a `.env` file with the variable: 
```text
SETUP_KEY=<netbird-setup-key>
``` 
