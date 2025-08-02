*** Settings ***
Resource    ../resources/variables.robot
Resource    ../resources/keywords.robot
Suite Setup     Lancer l'application
Suite Teardown  Fermer l'application

*** Test Cases ***

Connexion valide
    Se connecter    ${EMAIL}    ${PASSWORD}
    Element Should Be Visible    id=home_screen_title

Création et affichage d’un produit
    Se connecter    ${EMAIL}    ${PASSWORD}
    Créer un produit    TestProduit    99
    Vérifier que le produit est affiché    TestProduit
