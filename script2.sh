#!/bin/bash
# Script 2: FOSS Package Inspector

PACKAGE="git"

# Check if package is installed
if dpkg -l | grep -q $PACKAGE; then
    echo "$PACKAGE is installed."
    dpkg -l | grep $PACKAGE
else
    echo "$PACKAGE is NOT installed."
fi

echo ""

# Case statement for description
case $PACKAGE in
    git) echo "Git: a distributed version control system that enables open collaboration." ;;
    apache2) echo "Apache: the web server that built the open internet." ;;
    mysql) echo "MySQL: open source database powering millions of applications." ;;
    firefox) echo "Firefox: a browser supporting an open and private web." ;;
    *) echo "Unknown package." ;;
esac
