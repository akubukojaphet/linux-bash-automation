#!/bin/bash

USERNAME=$1

if [ -z "$USERNAME" ]; then
    echo "Usage: ./user_create.sh <username>"
    exit 1
fi

if id "$USERNAME" &>/dev/null; then
    echo "User '$USERNAME' already exists."
else
    sudo useradd -m "$USERNAME"
    echo "User '$USERNAME' created successfully."
fi
