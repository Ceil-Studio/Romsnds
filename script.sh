#!/bin/bash

# Vérification de la présence de l'argument
if [ -z "$1" ]; then
    echo "Erreur : Argument manquant. Précisez le nom du fichier à télécharger."
    exit 1
fi

FICHIER="$1"
URL="https://shogun.jeuxmangas.com/files/roms/ds/$FICHIER"

echo "Début du téléchargement : $URL"
wget "$URL"

if [ $? -eq 0 ]; then
    echo "Téléchargement terminé avec succès."
else
    echo "Erreur lors du téléchargement. Vérifiez le nom du fichier ou votre connexion."
    exit 1
fi

