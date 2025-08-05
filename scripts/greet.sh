#!/bin/bash
read -p "Enter your name : " username
files=$(ls ~/myproject)
echo "Hello $username!  Files : $files"
