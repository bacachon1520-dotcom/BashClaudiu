#!/bin/bash

# Script: comprova_fitxer.sh
# Descripció: Demana una ruta a l'usuari i comprova si existeix,
#             quin tipus és (fitxer o directori) i si té permisos de lectura.

echo "=== Comprovació de fitxers i directoris ==="
echo ""

# ---------------------------------------------------
# LECTURA de la ruta
# ---------------------------------------------------
read -p "Introdueix la ruta d'un fitxer o directori: " RUTA

# ---------------------------------------------------
# VALIDACIÓ D'ENTRADA: comprovem que no estigui buida
# -z retorna cert si la cadena és buida
# ---------------------------------------------------
if [ -z "$RUTA" ]; then
    echo "Error: No has introduït cap ruta."
    exit 1
fi

# ---------------------------------------------------
# COMPROVACIÓ D'EXISTÈNCIA
# -e retorna cert si la ruta existeix al sistema
# ---------------------------------------------------
if [ -e "$RUTA" ]; then

    # ---------------------------------------------------
    # TIPUS D'ELEMENT: fitxer regular o directori
    # -f retorna cert si és un fitxer regular
    # -d retorna cert si és un directori
    # ---------------------------------------------------
    if [ -f "$RUTA" ]; then
        TIPUS="fitxer"
    elif [ -d "$RUTA" ]; then
        TIPUS="directori"
    else
        TIPUS="element especial"
    fi

    echo "L'element $RUTA existeix i és un $TIPUS."

    # ---------------------------------------------------
    # PERMISOS DE LECTURA
    # -r retorna cert si l'usuari actual té permís de lectura
    # ---------------------------------------------------
    if [ -r "$RUTA" ]; then
        echo "Tens permisos per llegir aquest element."
    else
        echo "No tens permís de lectura."
    fi

else
    # La ruta no existeix
    echo "Error: La ruta $RUTA no es troba en el sistema."
fi
