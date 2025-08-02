*** Settings ***

Resource    ../resources/ui_keywords.robot

*** Test Cases ***

Envoi avec champs valides
    Ouvrir la page du formulaire
    Remplir formulaire contact    Alice Dupont    alice@example.com    Ceci est un message test.
    Vérifier confirmation
    Fermer le navigateur

Erreur - Nom vide
    Ouvrir la page du formulaire
    Remplir formulaire contact    ${EMPTY}    test@example.com    Test message
    Page Should Contain    Please enter your name
    Fermer le navigateur

Erreur - Email invalide
    Ouvrir la page du formulaire
    Remplir formulaire contact    Jean    invalide-email    Message test
    Page Should Contain    Please enter a valid email address
    Fermer le navigateur

Erreur - Message vide
    Ouvrir la page du formulaire
    Remplir formulaire contact    Bob    bob@example.com    ${EMPTY}
    Page Should Contain    Please enter a message
    Fermer le navigateur