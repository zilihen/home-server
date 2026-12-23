# Adguard Home Notes

Some notes:
- If you wish to expose adguard web UI, you may need to bind adguard web UI to another port on the host if using Ngnix Manager as it also listen on port 80 for its admin portal if you expose Ngnix Manager port to the host. 
- If using a VPN service such as netbird, the VPN might be listening on port 53 for all DNS query traffic (i.e. `0.0.0.0:53`), if this is the case adguard will conflict as it also listen on all DNS query traffic. To fix this, set adguard to listen to all DNS query traffic sent to the host ip on port 53 (i.e. `<host_ip>:53`).
    - Create `.env` file and set `HOST_IP=<host_ip>` or just manually edit the compose file

> [!note] 
> If using adguard for DNS resolver (DNS rewrite is what they called it), you would need to temporary expose it admin portal port to the host or use a VPN to access it. 
