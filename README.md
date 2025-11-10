sudo docker run -d --name senchadatabase --network senchaappconnect -p 5434:5432 senchadatabase 
docker run -d --name senchaapp --network senchaappconnect -p 8080:3000 senchaapp

1  docker
    2  sudo apt  install docker.io 
    3  sudo apt-get update
    4  sudo apt install docker.io 
    5  vi sencha_install1.expect
    6  vi Dockerfile
    7  sudo docker build -t senchafront .
    8  sudo docker images
    9  mkdir database
   10  cd database
   11  vi init.sql
   12  vi Dokcerfile
   13  sudo docker build -t database .
   14  cd ..
   15  vi Dockerfile
   16  rm Dockerfile
   17  vi Dockerfile
   18  vi init.sql
   19  sudo docker build -t database .
   20  sudo docker create network senchaconnect
   21  docker network create senchaappconnect
   22  sudo docker network create senchaappconnect
   23  sudo docker images
   24  sudo docker run -d --name senchafront --network senchaappconnect -p 8080:3000 senchaapp
   25  sudo docker run -d --name senchafront:latest --network senchaappconnect -p 8080:3000 senchaapp
   26  sudo docker run -d --name senchafront --network senchaappconnect -p 8080:3000 senchafront:latest
   27  sudo docker run --name senchadatabase1 --network senchaappconnect -itd database 
   28  sudo docker ps
   29  sudo docker exec -it daa333e06eba /bin/bash
   30  sudo docker exec -it a88379b80a38 bin/bash
   31  sudo docker logs senchadatabase1
   32  sudo docker exec -it a88379b80a38 bin/bash
   33  sudo doc













Database Dockerfile
-----------------------------------------------------

cat Dockerfile
# Use the official PostgreSQL image as the base image
FROM postgres

# Set environment variables for the PostgreSQL database
#ENV POSTGRES_DB usersdb
ENV POSTGRES_USER postgres
ENV POSTGRES_PASSWORD password@12

# Copy the SQL script to create tables and insert data
COPY init.sql /docker-entrypoint-initdb.d/
RUN pg_createcluster 15 sencha
#CMD service postgresql start && /bin/bash
# Expose the default PostgreSQL port
EXPOSE 5432

Init.sql file 
---------------------------------

-- Create the database 'usersdb'
CREATE DATABASE usersdb;

-- Connect to the database 'usersdb'
\c usersdb

CREATE SEQUENCE testcontent_id_seq;

CREATE TABLE testcontent (
    test_id TEXT DEFAULT ('test_' || nextval('testcontent_id_seq')),
    test_name TEXT,
    test_content TEXT,
    test_time INTEGER,
    PRIMARY KEY (test_id)
);

CREATE SEQUENCE user_id_seq START 1;

CREATE TABLE Users (
    User_ID TEXT DEFAULT ('user_' || nextval('user_id_seq')),
    User_Name VARCHAR(255),
    Email VARCHAR(255),
    Password VARCHAR(255),
    User_Role VARCHAR(255),
    test_id VARCHAR(255),
    test_name TEXT,
    test_response TEXT,
    feedback TEXT,
    time_remaining INTEGER,
    total_timespend INTEGER,
    final_submission BOOLEAN,
    current_question_no INTEGER,
    PRIMARY KEY (Email),
    CONSTRAINT fk_test_id
        FOREIGN KEY (test_id)
        REFERENCES testcontent (test_id)
        ON DELETE SET NULL
);

CREATE TABLE adminrole (
    email VARCHAR(255) NOT NULL,
    password VARCHAR(255) NOT NULL,
    role VARCHAR(50) NOT NULL,
    PRIMARY KEY (email)
);

INSERT INTO adminrole (email, password, role)
VALUES ('superadmin@celestialsys.com', 'password123', 'super_admin');
Build the image and Container (Database Container)
sudo docker build -t databasenew1 .
sudo docker run --name senchadatabase1 --network senchaappconnect -itd databasenew1

---------------------------------------------------------------------------------------------------------------------------------------------

Fontend App Containrization 
-------------------------------------------------

Dockerfile
FROM ubuntu
#RUN User=/root
RUN apt update -y \
    && apt install sudo \
    && apt install vim -y \
    && apt install wget -y \
    && apt install unzip
RUN sudo apt install openjdk-8-jre -y
RUN wget https://trials.sencha.com/cmd/7.6.0/SenchaCmd-7.6.0.87-linux-amd64.sh.zip
RUN unzip SenchaCmd-7.6.0.87-linux-amd64.sh.zip
#CMD ["/bin/bash"]

#RUN sh SenchaCmd-7.6.0.87-linux-amd64.sh
#RUN sudo touch sencha_response.txt
#RUN sudo chmod +x sencha_response.txt

#RUN sudo apt-get install expect -y
#RUN sudo chmod +x sencha_install.expect
#RUN sencha_install.expect

# Install the expect package
RUN apt-get update && apt-get install -y expect

# Copy the expect script for Sencha installation
COPY sencha_install1.expect /tmp/sencha_install1.expect

# Make the script executable
RUN chmod +x /tmp/sencha_install1.expect

# Run the expect script to automate Sencha installation
#RUN /tmp/sencha_install.expect

RUN expect -f /tmp/sencha_install1.expect
 
#RUN cat ~/.bashrc

# Check if Sencha is installed
RUN if [ -x "/root/bin/Sencha/Cmd/7.6.0.87/sencha" ]; then \
        echo "Sencha is installed"; \
    else \
        echo "Sencha is not installed"; \
  fi

# Set an environment variable for SenchaCmd path
ENV PATH="/root/bin/Sencha/Cmd/7.6.0.87:${PATH}"

RUN echo 'export PATH="/root/bin/Sencha/Cmd/7.6.0.87:${PATH}"' >> ~/.bashrc


# Run the container
#CMD ["/bin/bash"]

#RUN echo 'export PATH="/root/bin/Sencha/Cmd/7.6.0.87:${PATH}"' >> ~/.bashrc

#RUN sudo sh SenchaCmd-7.6.0.87-linux-amd64.sh > sencha_response.txt
#RUN sed -i 's#export PATH="/root/bin/Sencha/Cmd:#export PATH="/root/bin/Sencha/Cmd/7.6.0.87:#' ~/.bashrc 
   # && source  ~/.bashrc \  

# Verify that the path to the sencha executable is correct
RUN ls /root/bin/Sencha/Cmd/7.6.0.87/
RUN sudo chmod +x /root/bin/Sencha/Cmd/7.6.0.87/sencha

RUN apt-get update
RUN sudo apt install npm -y
RUN sudo apt install webpack -y
RUN sudo apt install git -y
RUN sudo git clone https://rajani0406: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@github.com/CelestialSystem/InterviewApp.git
WORKDIR /InterviewApp/server/client
RUN npm install -y
RUN /root/bin/Sencha/Cmd/7.6.0.87/sencha app build --dev
WORKDIR /InterviewApp/server
RUN npm install -y

# Create dbConfig.js
RUN touch dbConfig.js
RUN touch .dbConfig
RUN echo 'module.exports = {' > dbConfig.js && \
    echo '  user: "postgres",' >> dbConfig.js && \
    echo '  host: process.env.DB_HOST ,' >> dbConfig.js && \
    echo '  database: "usersdb",' >> dbConfig.js && \
    echo '  password: "password@12",' >> dbConfig.js && \
    echo '  port: 5432,' >> dbConfig.js && \
    echo '};' >> dbConfig.js


# Create .dbConfig
RUN echo 'module.exports = {' > .dbConfig && \
    echo '  user: "postgres",' >> .dbConfig && \
    echo '  host: process.env.DB_HOST ,' >> .dbConfig && \
    echo '  database: "usersdb",' >> .dbConfig && \
    echo '  password: "password@12",' >> .dbConfig && \
    echo '  port: 5432,' >> .dbConfig && \
    echo '};' >> .dbConfig
 
RUN npm run build


CMD ["node", "index.js"]

 
EXPOSE 3000
-------------------------------------------------------------------------

Expect File (sencha_install1.expect)
---------------
#!/usr/bin/expect -f

 

 

set installation_path "/root/bin/Sencha/Cmd/7.6.0.87"

 

spawn sh SenchaCmd-7.6.0.87-linux-amd64.sh

 

 

expect "OK \[o, Enter\], Cancel \[c\]"

 

expect -exact "\r
Click Next to continue, or Cancel to exit Setup.\r
Please read the following License Agreement. You must accept the terms of\r
this agreement before continuing with the installation.\r
\r
Sencha Cmd\r
Copyright (c) 2012-2021 Sencha Inc.\r
All rights reserved.\r
licensing@sencha.com\r
\r
http://www.sencha.com/legal/sencha-tools-software-license-agreement\r
\r
\r
Commercial License\r
------------------------------------------------------------------------------------------\r
Sencha Cmd is licensed commercially for free. See\r
http://www.sencha.com/legal/sencha-tools-software-license-agreement for\r
license terms.\r
\r
\r
Third Party Content\r
------------------------------------------------------------------------------------------\r
The following third party software is distributed with Sencha Cmd and is\r
provided under other licenses and/or has source available from other\r
locations.\r
\r
YUI Compressor (BSD licensed)\r
Site: https://github.com/yui/yuicompressor\r
\[Enter\]\r
"
send -- "\r"
expect -exact "\r
License: https://github.com/yui/yuicompressor/blob/master/LICENSE.TXT\r
\r
PhantomJS (BSD)\r
Site: http://www.phantomjs.org\r
License: https://github.com/ariya/phantomjs/blob/master/LICENSE.BSD\r
\r
Google Closure Compiler (Apache)\r
Site: http://code.google.com/p/closure-compiler/\r
License: http://www.apache.org/licenses/LICENSE-2.0\r
\r
Open-Vcdiff (Apache)\r
Site: http://code.google.com/p/open-vcdiff/\r
License: http://www.apache.org/licenses/LICENSE-2.0\r
\r
Mozilla Rhino (MPL)\r
Site: https://developer.mozilla.org/en-US/docs/Rhino\r
License: http://www.mozilla.org/MPL/2.0/\r
\r
GSON (Apache)\r
Site: http://code.google.com/p/google-gson/\r
License: http://www.apache.org/licenses/LICENSE-2.0\r
\r
JANSI (Apache)\r
\[Enter\]\r
"
send -- "\r"
expect -exact "\r
Site: https://github.com/fusesource/jansi\r
License: http://www.apache.org/licenses/LICENSE-2.0\r
\r
Ant-contrib (Apache)\r
Site: http://ant-contrib.sourceforge.net/\r
License: http://www.apache.org/licenses/LICENSE-2.0\r
\r
Ant (Apache)\r
Site: http://ant.apache.org/\r
License: http://www.apache.org/licenses/LICENSE-2.0\
\r
Apache Velocity (Apache)\r
Site: http://velocity.apache.org/\r
License: http://www.apache.org/licenses/LICENSE-2.0\r
\r
Commons-io (Apache)\r
Site: http://commons.apache.org/io/\r
License: http://www.apache.org/licenses/LICENSE-2.0\r
\r
slf4j (MIT)\r
Site: http://www.slf4j.org/\r
\r
slf4j (MIT)\r
Site: http://www.slf4j.org/\r
License: http://www.slf4j.org/license.html\r
\r
\[Enter\]\r
"
send -- "\r"
expect -exact "\r
Compass (MIT)\r
Site: http://github.com/chriseppstein/compass\r
License:\r
http://github.com/chriseppstein/compass/blob/stable/LICENSE.markdown\r
\r
Sass (MIT)\r
Site: http://rubygems.org/gems/sass\r
License: http://sass-lang.com/documentation/file.MIT-LICENSE.html\r
\r
FSSM (MIT)\r
Site:http://github.com/ttilley/fssm/blob/master/LICENSE\r
License: https://github.com/ttilley/fssm/blob/master/LICENSE\r
\r
ChunkyPNG (MIT)\r
Site: http://github.com/wvanbergen/chunky_png/wiki\r
License: https://github.com/wvanbergen/chunky_png/blob/master/LICENSE\r
\r
BSJSONAdditions (MIT)\r
Site: http://github.com/blakeseely/bsjsonadditions\r
License: http://sheepsystems.com/bookmacster/HelpBook/LicenseBlakeSeely.html\r
\r
Reachability (MIT)\r
Site: http://developer.apple.com/library/ios/#samplecode/Reachability\r
\[Enter\]\r
"
send -- "\r"
expect -exact "\r
License:\r
https://developer.apple.com/library/content/samplecode/Reachability/Listings/LICENSE_txt.html#//apple_ref/doc/uid/DTS40007324-LICENSE_txt-DontLinkElementID_3\r
\r
Apache Ant for Windows (Apache)\r
Site: http://ant.apache.org/bindownload.cgi\r
License: http://ant.apache.org/license.html\r
\r
phloc-css (Apache)\r
Site: https://code.google.com/p/phloc-css/\r
License: http://www.apache.org/licenses/LICENSE-2.0\r
\r
xfiledialog (Apache)\r
Site: https://code.google.com/p/xfiledialog/\r
License: http://www.apache.org/licenses/LICENSE-2.0\r
\r
7-Zip (LGPL)\r
Site: http://www.7-zip.org/sdk.html\r
License: http://www.7-zip.org/license.txt\r
\r
ES6 Module Loader (MIT)\r
Site: https://github.com/ModuleLoader/es6-module-loader\r
License:\r
https://github.com/ModuleLoader/es6-module-loader/blob/master/LICENSE-MIT\r
\[Enter\]\r
"
send -- "\r"

 

send "\r"

 

expect "https://github.com/ModuleLoader/es6-module-loader/blob/master/LICENSE-MIT"

 

 

send "\r"

 

 

send "THIS SOFTWARE IS DISTRIBUTED \"AS-IS\" WITHOUT ANY WARRANTIES, CONDITIONS AND REPRESENTATIONS WHETHER EXPRESS OR IMPLIED, INCLUDING WITHOUT LIMITATION THE IMPLIED WARRANTIES AND CONDITIONS OF MERCHANTABILITY, MERCHANTABLE QUALITY, FITNESS FOR A PARTICULAR PURPOSE, DURABILITY, NON-INFRINGEMENT, PERFORMANCE\r"

 

 

 

expect "Yes \[1\], No \[2\]\r"

 

#sleep 5

 

send "1\r"
expect "PRESS ENTER TO CONTINUE"

 

 

send "\r"

 

set timeout 20
exp_internal 1     # this is debug mode
#expect "Select the folder where you would like Sencha Cmd to be installed, then\r\nclick Next."
#send "\r"

 

expect "Where should Sencha Cmd be installed?"
send "\r"

 

 

expect "Which components should be installed?"
send "\r"

 

 

 

 

expect "Do you want to add sencha and sencha-7.6.0.87 to your PATH?"
send "1\r"

 

expect eof









Build Image and Containerization 
-------------------------------------------------------------

sudo docker build -t senchaupdate .
sudo docker run -d --name senchaupdate --network senchaappconnect -p 8080:3000 senchaupdate

Create a Default Network 
----------------------------------------------------------------

sudo docker network create senchaappconnect


deploy.sh 
-----------------------------------------------------------------------------------------------------

#!/bin/bash

sudo docker network create sencha_network
sudo docker build -t mydb ./database

sudo docker run -itd --name my_database --network sencha_network mydb


sudo sleep 5


dbip=$(sudo docker inspect -f '{{range .NetworkSettings.Networks}}{{.IPAddress}}{{end}}' my_database)



#sudo docker run -itd -p 8086:3000 --name senchaapp --network sencha_network -e ${dbip} frontapp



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






