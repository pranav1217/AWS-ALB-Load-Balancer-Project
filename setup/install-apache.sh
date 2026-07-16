#!/bin/bash

sudo dnf update -y
sudo dnf install httpd -y

sudo systemctl enable httpd
sudo systemctl start httpd
