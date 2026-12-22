# Networks 

> [!tip]
> Run `docker compose up -d` command here first! So, all non-internal networks are setup

All non-internal networks are created and managed here: 
- `management`
- `applications`

I also have my VPN service set up here. If you do not wished to use this service, you can remove it or change it to something else. 

> [!warning]
> Docker compose file does require at least one service to run. So, if you do remove the VPN service, there are some ways you can use to still set up the networks:
> - Create a dummy service 
> - Set an actual service
> - Manage the network somewhere else
> - Manually create the docker networks using the `docker network create` command


## Create `.env` file

Skip this if you are not using Netbird VPN. 

Create a `.env` file with the variable: 
```text
SETUP_KEY=<netbird-setup-key>
``` 
