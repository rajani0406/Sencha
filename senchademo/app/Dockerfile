#maintainer Rajani & Bharat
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

RUN sudo apt-get install expect -y
#RUN sudo chmod +x sencha_install.expect
RUN sencha_install.expect

# Install the expect package
RUN apt-get update && apt-get install -y expect

# Copy the expect script for Sencha installation
COPY sencha_install1.expect /tmp/sencha_install1.expect

# Make the script executable
RUN chmod +x /tmp/sencha_install1.expect

# Run the expect script to automate Sencha installation
RUN /tmp/sencha_install.expect

RUN expect -f /tmp/sencha_install1.expect
 
RUN cat ~/.bashrc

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
