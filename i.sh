#!/bin/bash

# Script: i.sh
# Descripció: Automatitza l'actualització del sistema i la instal·lació de paquets
#             definits mitjançant variables.

# ---------------------------------------------------
# VARIABLES: definim els paquets que volem instal·lar
# ---------------------------------------------------
PAQUETS="vim git curl"

# ---------------------------------------------------
# ACTUALITZACIÓ del sistema
# ---------------------------------------------------
echo "Actualitzant la llista de paquets..."
apt update

echo "Actualitzant els paquets instal·lats..."
apt upgrade -y

# ---------------------------------------------------
# INSTAL·LACIÓ dels paquets definits a la variable
# ---------------------------------------------------
echo "Instal·lant els paquets: $PAQUETS"
apt install -y $PAQUETS

echo "Procés finalitzat correctament. Paquets instal·lats: $PAQUETS"
