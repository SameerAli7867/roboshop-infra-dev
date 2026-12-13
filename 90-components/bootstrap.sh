#!/bin/bash

component=$1
dnf install ansible -y
ansible-pull -U https://github.com/SameerAli7867/ansible-roboshop-roles-tf.git -e component=$1 -e env=$2 main.yaml