#!/bin/bash -xe
            sudo docker pull aaronjrichardson/dockerfile:latest && \
            sudo docker stop test-container
            sudo docker rm test-container
            sudo docker run -d -p 80:80 --restart unless-stopped --name test-container aaronjrichardson/dockerfile:latest && \