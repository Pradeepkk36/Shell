#!/bin/bash

read -p "please enter your name:" name
echo "hello $name"

### alternate way to read input ###

# printf "Please enter your name: " 
# read 'name' 
# echo "hello ${name}" # alternate way to use variable