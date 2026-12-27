#!/usr/bin/env bash

compter_fichiers() {
    ls -1 | wc -l
}

nombre_fichiers=$(compter_fichiers)
reponse=-1

echo "Combien de fichiers se trouvent dans le répertoire actuel ?"

while [ "$reponse" -ne "$nombre_fichiers" ]; do
    read -r -p "Entrez votre estimation : " reponse

    if ! [[ "$reponse" =~ ^[0-9]+$ ]]; then
        echo "Veuillez entrer un nombre entier valide."
    elif [ "$reponse" -lt "$nombre_fichiers" ]; then
        echo "Trop bas ! Essayez encore."
    elif [ "$reponse" -gt "$nombre_fichiers" ]; then
        echo "Trop haut ! Essayez encore."
    fi
done

echo "Félicitations ! Vous avez trouvé le bon nombre de fichiers ($nombre_fichiers)."
