# Downloads services

Contains: 
- Torrents and Indexer
  - Gluetun: VPN client
  - qBittorrent: Torrent client
  - Prowlarr: Torrent tracker and usenet indexer manager
  - Flaresolverr: Proxy server to bypass Cloudflare and DDoS-GUARD protection (i.e. "verify you are not a bot", etc.). 
- The arr stacks
  - Bazarr
  - Radarr
  - Sonarr
  - Seerr
    - This need access to Jellyfin so either put it under the `applications` network or put Jellyfin under the `downloads` network. 
  - Lidarr



