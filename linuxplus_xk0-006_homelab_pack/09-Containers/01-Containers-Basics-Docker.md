# Lab 09.01 — Containers Basics (Docker)

## Goal
Learn container fundamentals: images, containers, ports, volumes.

## Install (Ubuntu)
```bash
$ sudo apt -y update
$ sudo apt -y install docker.io
$ sudo systemctl enable --now docker
$ systemctl is-active docker
```

### Expected output
```text
active
```

## Step 1 — Run a test container
```bash
$ sudo docker run --rm hello-world
```

### Expected output
You should see a “Hello from Docker!” message.

## Step 2 — Run nginx and map a port
```bash
$ sudo docker run -d --name web -p 8080:80 nginx:latest
$ sudo docker ps
$ curl -I http://localhost:8080 | head
```

### Expected output (example)
`docker ps` shows `web` running.
`curl -I` shows `HTTP/1.1 200 OK`.

## Step 3 — Volumes
```bash
$ mkdir -p ~/lab09/html
$ echo "Hello container" > ~/lab09/html/index.html
$ sudo docker run -d --name web2 -p 8081:80 -v $HOME/lab09/html:/usr/share/nginx/html:ro nginx:latest
$ curl http://localhost:8081
```

### Expected output
```text
Hello container
```

## Cleanup
```bash
$ sudo docker rm -f web web2
$ sudo docker images | head
```

## Checkpoint
- You can run containers, map ports, and mount volumes.
