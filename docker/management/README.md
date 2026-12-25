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
  - Currently only portainer and the docker socket proxy are on this network. The docker socket proxy allow me to set permissions (e.g. only read access is allowed) on other services that uses this proxy to access the docker socket which is why this network is set to internal only. Currently, only portainer require access to the docker socket to read and manage the docker container, by default, the proxy does not grant write access via the docker socket for any services including portainer.
