*** Settings ***
Library    AppiumLibrary

*** Keywords ***
Lancer l'application
    Open Application    ${REMOTE_URL}    platformName=${PLATFORM}    deviceName=${DEVICE_NAME}    app=${APP_PATH}    automationName=${AUTOMATION_NAME}
    Set Appium Timeout  ${TIMEOUT}

Fermer l'application
    Close Application

Se connecter
    [Arguments]    ${email}    ${password}
    Input Text    id=email_field    ${email}
    Input Text    id=password_field    ${password}
    Click Element    id=login_button

Créer un produit
    [Arguments]    ${nom}    ${prix}
    Click Element    id=add_product_button
    Input Text    id=product_name_field    ${nom}
    Input Text    id=product_price_field   ${prix}
    Click Element    id=submit_product_button

Vérifier que le produit est affiché
    [Arguments]    ${nom}
    Element Should Be Visible    accessibility_id=${nom}
