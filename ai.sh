#!/bin/bash

# Script: ai.sh
# Descripció: Automatitza la instal·lació de paquets rebuts com a paràmetres
#             des de la línia de comandes.
# Ús: ./ai.sh paquet1 paquet2 ...

# ---------------------------------------------------
# CONTROL D'ERRORS: comprovem que s'han passat paràmetres
# $# conté el nombre de paràmetres rebuts
# ---------------------------------------------------
if [ $# -eq 0 ]; then
    echo "Error: No has indicat cap paquet."
    echo "Ús: ./ai.sh paquet1 paquet2 ..."
    exit 1
fi

# ---------------------------------------------------
# ACTUALITZACIÓ del sistema
# ---------------------------------------------------
echo "Actualitzant la llista de paquets..."
apt update

echo "Actualitzant els paquets instal·lats..."
apt upgrade -y

# ---------------------------------------------------
# INSTAL·LACIÓ dels paquets rebuts com a paràmetres
# $@ conté tots els paràmetres passats a l'script
# ---------------------------------------------------
echo "Instal·lant els paquets: $@"
apt install -y $@

echo "Procés finalitzat. S'han instal·lat $# paquet(s): $@"
