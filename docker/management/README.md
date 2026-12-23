# Management Services

Contains: 
- Portainer
    - Access and monitor all docker containers via the docker socket proxy. By default, I have its write permission set to false. If you wish to enable write permission, go to the `environment` field under the `socket-proxy` service and set `POST` to `"1"`.
- Nginx Manager
    - IP Address: `172.20.10.10`
- Adguard Home
- Docket Socket Proxy

Network created: 
- `socket_proxy`
  - subnet: `172.20.0.0/24`
  - internal? Yes

To use an external network, you need to define it in the docker compose file and set `external: true`. This just tell docker that these networks were created outside this compose file either through an another external compose file or using the `docker network create` command, and you would like to connect to it. Otherwise, it will try to create the network with `directory_name_network_name` if `external: true` and `name` are not set. If `name` field is set but `external: true` is not, it may throw an error if a docker network name defined in `name` already exist. 
- Make sure the network `name` field match with the external network name or at least the name of key need to match if you omit the `name` field.
    - Services will reference the key to be placed in that external network not what is set in the `name` field but the `name` field is required and need to be set to reference the external network name if the name of key does not match the external network name. 
