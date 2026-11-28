#!/bin/bash -xe
            sudo docker pull aaronjrichardson/dockerfile:latest && \
            sudo docker stop test-container
            sudo docker rm test-container
            sudo docker run -d -p 8082:80 --restart always --name test-container aaronjrichardson/dockerfile:latest && \
            reboot