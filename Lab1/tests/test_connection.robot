*** Settings ***
Resource    ../resources/db_keywords.robot

*** Test Cases ***
Test MongoDB Connection
    Connect to MongoDB
    Disconnect From MongoDB
