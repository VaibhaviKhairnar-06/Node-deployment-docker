# Deployment of Node Using Docker.

This project demonstrates the steps to create a node and proxy container to deploy node using Docker.

***

# Setup Illustration:

![setup illustration](./img/container%20setup.png)




# Prerequisites:

- Docker: Make sure to install Docker on your machine.

- Ports: As this is node deployment, it is essential to enable ports 3000 and 80 on your host machine.

# Steps.

## Step 1:

This project includes a Dockerfile to build the application inside a container.

To build a Docker image:

```docker build -t nodeimg .```
<br>To run the container:

```docker run -d --name mynode nodeimg```

Do refer to the "Dockerfile" in the repository.
<br>For details, go through the image below:

![cmds for git clone](./img/cmds%20for%20git%20clone.png)

***


## Step 2:

After creating a node container using a Dockerfile. Create a proxy container of Nginx.
<br>
Command to run nginx container:
<br> ```docker run -d -p 80:80 --name proxy --link mynode:nodeimg nginx```

We are linking proxy and node container because node is a backend server. It is not a good practice to access the backend through the internet.<br>Node listens on non-standard port (3000) and not default ports like 80 for HTTP or 443 for HTTPS.<br>Serving traffic on standard web ports like 80/443 is good practice so the users don't have to specify ports.

***
## Step 3:
To convert Nginx into a proxy server, proxy_pass needs to be added in the default.conf file. 

Commands:

1. To enter inside the proxy container:<br>
```docker exec -it proxy /bin/bash```

2. Install Vim to edit the default.conf file.

3. Path to default.conf file:<br>
```cd /etc/nginx/conf.d/```

4. ```vim default.conf``` &rarr; location block &rarr; add &rarr; ```proxy_pass http://mynode:3000;```

<br>

![default.conf img](./img/default.conf%20file.png)

5. Save file and exit.

6. On Dockerhost: ```docker restart proxy```

<br>Instead of installing service management commands like ``systemctl`` inside the container to restart Nginx, use this command and restart the whole container.

***

## Step 4:

To test the service, send a request to the IP address.
***

*Last updated: May 2026*

