# SETUP

- Clone the repo:
```shell
git clone https://github.com/rubber-duckyy/lombard.git
```

- Navigate to the lombard directory
```shell
cd lombard
```



# AUTOMATED INSTALLATION
- run the `setup.sh` script
```shell
chmod +x setup.sh
sudo ./setup.sh
```

# MANUAL INSTALLATION

1. Install required dependencies
```shell
sudo apt update -y && sudo apt install docker.io unzip docker-compose composer php-cli php-mbstring php-xml -y && sudo apt-get install ca-certificates curl gnupg lsb-release -y
```

2. Unzip the lab
```shell
unzip lab.zip && cd lab
```

3. verify `docker` and `docker-compose` installation
```shell
sudo docker --help && sudo docker-compose --help
```

4. Install docker specific dependencies
```shell
cd DVWA/vulnerabilities/api
composer install --ignore-platform-reqs
cd ../../../
```

5. Start the lab
```shell
sudo docker-compose up --build -d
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
- DVWA (alt user): 1337 ~ charley
- bWAPP: bee ~ bug

---
