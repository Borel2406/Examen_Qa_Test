*** Settings ***
Resource    ../resources/db_keywords.robot
Library     Collections

*** Variables ***
${COLLECTION}    products

*** Test Cases ***

Create Product - OK
    Connect To MongoDB
    ${product}=    Create Dictionary    title=Test Jacket    price=59.99    category=clothing
    ${result}=     Insert Document To Collection    ${COLLECTION}    ${product}
    Should Not Be Empty    ${result}
    Disconnect From MongoDB

Create Product - KO (Missing Field)
    Connect To MongoDB
    ${product}=    Create Dictionary    price=39.99    category=shoes
    ${result}=     Insert Document To Collection    ${COLLECTION}    ${product}
    Should Not Be Empty    ${result}
    Disconnect From MongoDB
