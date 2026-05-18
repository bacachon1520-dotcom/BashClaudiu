#!/bin/bash

# Script: crear_usuari.sh
# Descripció: Demana dades a l'usuari amb read i crea un usuari del sistema
#             amb el grup indicat.

# Netejar la pantalla per millor experiència d'usuari
clear

echo "=== Creació d'usuari del sistema ==="
echo ""

# ---------------------------------------------------
# LECTURA del nom d'usuari
# -p mostra el text del prompt en la mateixa línia
# ---------------------------------------------------
read -p "Introdueix el nom d'usuari desitjat: " NOM_USUARI

# Validació: comprovem que no estigui buit
if [ -z "$NOM_USUARI" ]; then
    echo "Error: No has introduït cap nom d'usuari."
    exit 1
fi

# ---------------------------------------------------
# LECTURA del comentari / nom complet
# ---------------------------------------------------
read -p "Introdueix el nom complet o comentari: " NOM_COMPLET

# Validació: comprovem que no estigui buit
if [ -z "$NOM_COMPLET" ]; then
    echo "Error: No has introduït cap comentari."
    exit 1
fi

# ---------------------------------------------------
# LECTURA del nom del grup
# ---------------------------------------------------
read -p "Introdueix el nom del grup: " NOM_GRUP

# Validació: comprovem que no estigui buit
if [ -z "$NOM_GRUP" ]; then
    echo "Error: No has introduït cap grup."
    exit 1
fi

# ---------------------------------------------------
# ACCIONS: crear grup i usuari
# ---------------------------------------------------

# Crear el grup si no existeix
echo "Creant el grup '$NOM_GRUP'..."
groupadd $NOM_GRUP 2>/dev/null && echo "Grup creat." || echo "El grup ja existia."

# Crear l'usuari amb el comentari i el grup primari indicats
echo "Creant l'usuari '$NOM_USUARI'..."
useradd -c "$NOM_COMPLET" -g "$NOM_GRUP" "$NOM_USUARI"

# Missatge de confirmació final
echo ""
echo "L'usuari $NOM_USUARI s'ha creat correctament dins del grup $NOM_GRUP"
