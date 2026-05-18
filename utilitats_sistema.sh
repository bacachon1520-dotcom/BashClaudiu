#!/bin/bash

# Script: utilitats_sistema.sh
# Descripció: Script de gestió de sistema que utilitza funcions modulars
#             per separar les diferents tasques.

# ===================================================
# DEFINICIÓ DE FUNCIONS (sempre abans de cridar-les)
# ===================================================

# ---------------------------------------------------
# Funció: benvinguda
# Descripció: Rep un nom com a paràmetre i mostra un missatge personalitzat.
# Paràmetres: $1 = nom de l'alumne
# ---------------------------------------------------
benvinguda() {
    local NOM=$1
    echo "Hola $NOM, anem a comprovar el sistema"
}

# ---------------------------------------------------
# Funció: comprova_usuari
# Descripció: Rep un nom d'usuari i verifica si existeix a /etc/passwd.
# Paràmetres: $1 = nom d'usuari a comprovar
# ---------------------------------------------------
comprova_usuari() {
    local USUARI=$1

    # grep -q busca silenciosament l'usuari al fitxer /etc/passwd
    if grep -q "^$USUARI:" /etc/passwd; then
        echo "L'usuari '$USUARI' existeix al sistema."
    else
        echo "L'usuari '$USUARI' NO existeix al sistema."
    fi
}

# ---------------------------------------------------
# Funció: calculadora_espai
# Descripció: Mostra l'espai lliure de la partició principal (/).
# Paràmetres: cap
# ---------------------------------------------------
calculadora_espai() {
    echo "=== Espai disponible a la partició principal (/) ==="
    df -h /
}

# ===================================================
# LÒGICA PRINCIPAL (fora de les funcions)
# ===================================================

echo "=== Script de gestió del sistema ==="
echo ""

# 1. Demanar el nom de l'alumne i cridar benvinguda
read -p "Introdueix el teu nom: " NOM_ALUMNE
benvinguda "$NOM_ALUMNE"
echo ""

# 2. Demanar un nom d'usuari i cridar comprova_usuari
read -p "Introdueix un nom d'usuari del sistema a verificar: " NOM_USUARI_SISTEMA
comprova_usuari "$NOM_USUARI_SISTEMA"
echo ""

# 3. Cridar calculadora_espai per tancar l'execució
calculadora_espai
