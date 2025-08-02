*** Settings ***
Resource    ../resources/db_keywords.robot

*** Test Cases ***

Update Product OK - Existing Product
    Connect to MongoDB
    ${query}=    Create Dictionary    title=Test Jacket
    ${update}=   Create Dictionary    price=69.99
    ${result}=   Update Document In Collection    ${COLLECTION}    ${query}    ${update}
    Should Be Equal As Integers    ${result}    1
    Disconnect From MongoDB

Update Product KO - Nonexistent Product
    Connect to MongoDB
    ${query}=    Create Dictionary    title=ProductThatDoesNotExist
    ${update}=   Create Dictionary    price=69.99
    ${result}=   Update Document In Collection    ${COLLECTION}    ${query}    ${update}
    Should Be Equal As Integers    ${result}    0
    Disconnect From MongoDB
