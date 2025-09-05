# SETUP

- Clone the repo:

```shell
git clone https://github.com/rubber-duckyy/lombard.git
```

- Navigate to the lombard directory and unzip lab

```shell
cd lombard;unzip lab.zip
```

- Navigate to the lab directory.

# AUTOMATED INSTALLATION
- todo

# MANUAL INSTALLATION
1. Install docker engine

```
sudo apt update -y && sudo apt install docker.io -y
```

2. Install other dependencies for docker

```
sudo apt-get install ca-certificates curl gnupg lsb-release -y
```

3. Test docker installation and then start and enable the service (enabling it will make it start automatically on login)

```
sudo docker run hello-world
```

4. Install docker compose

```
DOCKER_CONFIG=${DOCKER_CONFIG:-$HOME/.docker}; mkdir -p $DOCKER_CONFIG/cli-plugins; curl -SL https://github.com/docker/compose/releases/download/v2.39.2/docker-compose-linux-x86_64 -o $DOCKER_CONFIG/cli-plugins/docker-compose; chmod +x $DOCKER_CONFIG/cli-plugins/docker-compose
```

5. Verify docker compose installation

```
docker compose version
```

6. Start the entire lab environment

```
cd /PATH/TO/LAB
```
> the lab directory contains a file called `docker-compose.yml`

```
docker compose up --build -d
```

This command will
- download the required images
- build the container
- start all services in background
- setup a shared MySQL database
- configure file permissions automatically

7. Access the landing page and setup the database and application
- lab landing page - **http://localhost:8080**
- visit: **http://localhost:8081/setup.php** and click on *create/reset database*
> a database will be configured with host: mysql, name: dvwa, username: dvwa, password: dvwa_pass

- visit - ***http://localhost:8082/install.php** and click on "here" hyperlink
> a database will be configured with host: mysql, name: bwapp, username: bwapp, password: bwapp_pass

### DEFAULT CREDENTIALS

- DVWA: admin ~ password
- bWAPP: bee ~ bug

---
