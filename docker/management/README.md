# Management Services

Contains: 
- Portainer
- Nginx Manager
- Adguard Home

Internal Network
- `socket_proxy`

To use external network, you need to define them in the docker compose file and set `external: true`. This just tell docker that these networks were created outside this compose file either through external compose file or using the `docker network create` command. Otherwise, it will try to create the network if `external: true` is not set and if docker network with this name already exist, it will throw an error. 
- Make sure the network `name` field match with the external network name or at least the key need to match if you omit the `name` field.
