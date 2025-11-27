#!/bin/bash
sudo apt update -y
sudo apt install -y nodejs npm git
sudo npm install -g yarn
npx create-strapi-app@latest my-project --quickstart
cd my-project
nohup npm run develop &