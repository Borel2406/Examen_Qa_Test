*** Settings ***
Library           RequestsLibrary
Resource          ../resources/variables.robot

*** Test Cases ***

# 1. Test valide : Récupérer toutes les commandes
Get All Orders - Valide
    Create Session    ebay    ${BASE_URL}    headers=${HEADERS}
    ${response}=    GET    ebay    /order
    Status Should Be    ${response}    200
    Should Contain    ${response.content}    orders

# 2. Test invalide : Token incorrect
Get All Orders - Token Invalide
    ${bad_headers}=    Set Variable    {"Authorization": "Bearer FAUX_TOKEN", "Content-Type": "application/json"}
    Create Session    ebay_bad    ${BASE_URL}    headers=${bad_headers}
    ${response}=    GET    ebay_bad    /order
    Status Should Be    ${response}    401
    Should Contain    ${response.content}    Access token is invalid

# 3. Test invalide : Mauvais ID de commande
Get Order By ID - Invalide
    Create Session    ebay    ${BASE_URL}    headers=${HEADERS}
    ${fake_id}=    Set Variable    9999999999
    ${response}=    GET    ebay    /order/${fake_id}
    Status Should Be    ${response}    404
    Should Contain    ${response.content}    Order not found
