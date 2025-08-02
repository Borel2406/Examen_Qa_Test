*** Settings ***
Library    SeleniumLibrary

*** Variables ***
${URL}    https://automationplayground.com/crm/index.html


*** Keywords ***

Ouvrir la page du formulaire
    Open Browser    ${URL}    chrome
    Maximize Browser Window

Fermer le navigateur
    Close Browser

Remplir formulaire contact
    [Arguments]    ${nom}    ${email}    ${message}
    Input Text    name=contact_name    ${nom}
    Input Text    name=contact_email    ${email}
    Input Text    name=contact_message    ${message}
    Click Button    id=submit

Vérifier confirmation
    Wait Until Page Contains    Thanks for contacting us
