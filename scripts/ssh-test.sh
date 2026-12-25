#!/usr/bin/env bash

# Checking if homelab can access other PCs in my network
# script is reading hostnames from ~/.ssh/config

for i in macbook PC1 ; do
  ssh "$i" uname -n || echo "$i: no access"
done
