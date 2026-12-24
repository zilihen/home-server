# Gluetun Notes

These are some important notes in regards to Gluetun: 
- Any services that route their traffic through Gluetun need to have their network mode set to Gluetun (i.e. `network_mode: service:gluetun`). Do not set anything under `networks`, accessing those services web interface will be done via Gluetun. 
  - Services will have their port exposed to the host via Gluetun service under `ports` instead under themselves. If you do not wish to expose the host to host, just have your local proxy manager map `gluetun.mydomain` to `gluetun:<port-number>` or `<gluetun-docker-ip>:<port_number>` where `<port-number>` is the port number of the service you wish to access. 
- Depending on your VPN provider, some VPN will not use all environment variables see [Gluetun Providers Wiki](https://github.com/qdm12/gluetun-wiki/tree/main/setup/providers) for more information.


## VPN Configuration

This is important: 
- If your VPN provider gives you a static port number then you just need to set:
  - `FIREWALL_VPN_INPUT_PORTS=<port-number(s)>` in .env and pass that env variable to Gluetun service and qBittorrent service for `TORRENTING_PORT` in the compose file. 
- If your VPN dynamically gives a port number everytime you reconnect to the tunnel then the configuration changes. Instead of manually setting it under qBittorrent, we will need to have Gluetun run a command to pass the port number to qBittorrent for every reconnection. I already have the command set up in the `.env.example` file. So, just pass those in and also set in the compose file: 
  - `VPN_PORT_FORWARDING=on`, so it tells your VPN to allocate and forward the port to Gluetun client.
  - `PORT_FORWARD_ONLY=on`, this may or may not be needed, I just enabled it because I want to restrict Gluetun VPN to only handle inbound traffic via the VPN's port forwarding API. This is for more control and security. 

See [Gluetun Setup Wiki](https://github.com/qdm12/gluetun-wiki/tree/main/setup) for more information.  


> [!warning]
> Make sure you do NOT forward any ports that your VPN listen to on your router. 

> [!tip]
> qBittorrent may reject port forwarding API request when Gluetun try to pass the port number to qBittorrrent due to security. If so, open qBittorrent Web UI, go to `Tools -> Options -> Web UI` and enable `Bypass authentication for clients on localhost`.

## Testing

We now need to test to make sure it works

Run the command to get host public ip
```sh
curl https://api.ipify.org
```

Then run (assuming your container name is `gluetun`)
```sh
docker run --rm --network=container:gluetun alpine:3.22 sh -c "apk add wget && wget -qO- https://ipinfo.io"
```

You should you get two different IP addresses. For more testing go to: [Gluetun Testing Wiki](https://github.com/qdm12/gluetun-wiki/blob/main/setup/test-your-setup.md)

Testing kill switch, run 
```sh
docker stop gluetun
```

Then run
```sh
docker run --rm --network=container:gluetun alpine:3.22 sh -c "apk add wget && wget -qO- https://ipinfo.io"
```

You should get a connection error. This is expected. 

Start it again
```sh 
docker start gluetun
```
