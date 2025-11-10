#!/bin/bash

sudo docker network create sencha_network
sudo docker build -t mydb ./database
 
sudo docker run -itd --name my_database --network sencha_network mydb


sudo sleep 5


dbip=$(sudo docker inspect -f '{{range .NetworkSettings.Networks}}{{.IPAddress}}{{end}}' my_database)



sudo docker run -itd -p 8086:3000 --name senchaapp --network sencha_network -e ${dbip} frontapp



sudo docker build -t frontapp ./app


sudo docker run -itd -p 8086:3000 --name senchaapp --network sencha_network -e DB_HOST=${dbip} frontapp

#sudo docker build -t mydb ./database

#sudo docker network create sencha_network

#sudo docker run -itd --name my_database --network sencha_network mydb
#sudo docker run -itd -p 8086:3000 --name senchaapp --network sencha_network -e ${dbip} frontapp

 

#dbip=$(sudo docker inspect -f '{{range .NetworkSettings.Networks}}{{.IPAddress}}{{end}}' my_database)

 

# sudo docker network create sencha_network

#sudo docker run -itd -p 8086:3000 --name senchaapp --network sencha_network -e ${dbip} frontapp

#APP_IP=$(docker inspect -f '{{range .NetworkSettings.Networks}}{{.IPAddress}}{{end}}' mysencha)

# sudo docker exec -it mydb bash -c "echo 'host    all             all             $APP_IP/32               trust' >> /etc/postgresql/15/sencha/pg_hba.conf"

# sudo docker exec -it my_database bash -c "echo 'host    all             all             $APP_IP               trust' >> /etc/postgresql/15/sencha/pg_hba.conf && pg_ctl reload -D /var/lib/postgresql/data"

#sudo docker exec -it databasecontainer su - postgres -c "echo 'host    all             all             172.20.0.2             trust' >> /etc/postgresql/15/sencha/pg_hba.conf && pg_ctlcluster 15 sencha reload"

#sudo sleep 5
