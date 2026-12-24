# Management Services

Contains: 
- Portainer
    - Access and monitor all docker containers via the docker socket proxy. By default, I have its write permission set to false. If you wish to enable write permission, go to the `environment` field under the `socket-proxy` service and set `POST` to `"1"`.
- Adguard Home
- Docket Socket Proxy

Network created: 
- `socket_proxy`
  - subnet: `172.20.0.0/24`
  - internal? Yes