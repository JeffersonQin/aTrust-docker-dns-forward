# aTrust-docker-dns-forward

Based on [docker-easyconnect](https://github.com/docker-easyconnect/docker-easyconnect).

## Feature

- basically all the same
- also expose dns service as `udp://127.0.0.1:1153`

## Usage

Launch the docker by the following command:

```bash
docker run --rm --device /dev/net/tun --cap-add NET_ADMIN -ti -e PASSWORD=xxxx -e URLWIN=1 -v $HOME/.atrust-data:/root -p 127.0.0.1:5901:5901 -p 127.0.0.1:1080:1080 -p 127.0.0.1:8888:8888 -p 127.0.0.1:54631:54631 -p 127.0.0.1:1153:1153/tcp -p 127.0.0.1:1153:1153/udp --sysctl net.ipv4.conf.default.route_localnet=1 docker.io/jeffersonqin/atrust-docker-dns-forward:latest
```

## Development

Build the docker:

```bash
docker build -t jeffersonqin/atrust-docker-dns-forward:latest .
```

Push:


```bash
docker push jeffersonqin/atrust-docker-dns-forward:latest
```
