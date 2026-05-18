#!/bin/bash

# Script: entrada_segura.sh
# Descripció: Utilitza un bucle until per obligar l'usuari a introduir una ruta
#             vàlida, i després un while per fer un compte enrere.

echo "=== Validació d'entrada i processament ==="
echo ""

# ---------------------------------------------------
# BUCLE UNTIL: s'executa MENTRE la condició és FALSA
# Es detura quan la ruta introduïda existeix al sistema
# ---------------------------------------------------
until [ -e "$RUTA" ]; do

    read -p "Introdueix una ruta existent (o 'sortir' per acabar): " RUTA

    # Control de sortida: si l'usuari escriu 'sortir', acabem
    if [ "$RUTA" = "sortir" ]; then
        echo "Sortint de l'script."
        exit 0
    fi

    # Si la ruta no és vàlida, mostrem error i tornem a demanar
    if [ ! -e "$RUTA" ]; then
        echo "La ruta no és vàlida, torna-ho a intentar."
    fi

done

echo "Ruta vàlida introduïda: $RUTA"
echo ""

# ---------------------------------------------------
# LECTURA del número per al compte enrere
# ---------------------------------------------------
read -p "Introdueix un número per al compte enrere (1-5): " NUM

# Validació: comprovem que sigui un valor numèric
# L'expressió regular ^[0-9]+$ comprova que només conté dígits
if ! [[ "$NUM" =~ ^[0-9]+$ ]]; then
    echo "Error: '$NUM' no és un valor numèric vàlid."
    exit 1
fi

# ---------------------------------------------------
# BUCLE WHILE: s'executa MENTRE la condició és CERTA
# Fa el compte enrere des de NUM fins a 0
# ---------------------------------------------------
while [ $NUM -gt 0 ]; do
    echo "Processant l'element en $NUM segons..."
    NUM=$((NUM - 1))
done

echo "Processament completat!"
