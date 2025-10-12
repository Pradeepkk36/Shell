#!/bin/bash

USERID=$(id -u)

R="\e[31m"
G="\e[32m"
Y="\e[33m"
N="\e[0m"

LOG_DIR="/var/log/script-logs"
LOG_FILE=$(echo $0 | cut -d "." -f1 )
TIMESTAMP=$(date "+%Y-%m-%d-%H:%M:%S")
LOG_FILE_NAME="$LOG_DIR/$LOG_FILE-$TIMESTAMP.log"

VALIDATE(){
    if [ $1 -ne 0 ]
    then 
        echo -e "$2 ... $R FAILURE $N"
        exit 1
    else
        echo -e "$2 ... $G SUCCESS $N"
    fi
}
mkdir -p "$LOG_DIR" || { echo "Cannot create $LOG_DIR" >&2; exit 1; }
echo "Script Started Executing At :$TIMESTAMP" &>>$LOG_FILE_NAME
if [ $USERID -ne 0 ]
then
    echo "ERROR: you must have sudo access to execute this script"
    exit 1
fi

for package in $@
do 
    dnf list installed $package &>>$LOG_FILE_NAME
    if [ $? -ne 0 ]
    then
        dnf install $package -y &>>$LOG_FILE_NAME
        VALIDATE $? "Installing $package"
    else 
        echo -e "$package is already $Y .. INSTALLED $N"
    fi
done
