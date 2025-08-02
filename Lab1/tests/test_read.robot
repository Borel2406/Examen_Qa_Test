*** Settings ***
Resource    ../resources/db_keywords.robot

*** Test Cases ***

Read Product OK - By Title
    Connect to MongoDB
    ${query}=    Create Dictionary    title=Test Jacket
    ${result}=    Find Document From Collection    ${COLLECTION}    ${query}
    Should Not Be Empty    ${result}
    Disconnect From MongoDB

Read Product KO - Nonexistent Title
    Connect to MongoDB
    ${query}=    Create Dictionary    title=ProductThatDoesNotExist
    ${result}=    Find Document From Collection    ${COLLECTION}    ${query}
    Run Keyword If    '${result}' != '${NONE}'    Fail    Product should not exist, but was found: ${result}
    Disconnect From MongoDB
