#!/bin/bash
echo "setting up  environment...."
sudo apt update 
packages = "tree curl"
for pkg in $packages[@]}; do
if dpkg -l | grep -q "$pkg"; then 
echo  "pkg already installed"
else 
echo "installing... $pkg..."
sudo apt install -y $pkg
fi
done
echo "Packages installed : $(dpkg -l |grep 'tree\|curl')"

