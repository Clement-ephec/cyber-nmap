#!/bin/bash
echo "🔍 Lancement de nmap sur la cible : $1"
nmap -Pn "$1"
