*** Settings ***
Resource    ../resources/db_keywords.robot

*** Test Cases ***

Delete Product OK - Existing Product
    Connect to MongoDB
    ${query}=    Create Dictionary    title=Test Jacket
    ${delete_count}=    Delete Document From Collection    ${COLLECTION}    ${query}
    Should Be Equal As Integers    ${delete_count}    1
    Disconnect From MongoDB

Delete Product KO - Nonexistent Product
    Connect to MongoDB
    ${query}=    Create Dictionary    title=ProductThatDoesNotExist
    ${delete_count}=    Delete Document From Collection    ${COLLECTION}    ${query}
    Should Be Equal As Integers    ${delete_count}    0
    Disconnect From MongoDB
