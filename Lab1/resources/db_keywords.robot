*** Settings ***
Library    ../libraries/mongo_library.py    WITH NAME    Mongo

*** Variables ***
${MONGO_URI}     mongodb+srv://Borel:Borel2406@clusterqa.n7qpn4a.mongodb.net/?retryWrites=true&w=majority&appName=ClusterQA
${DB_NAME}       fakestore
${COLLECTION}    products

*** Keywords ***
Connect to MongoDB
    Mongo.connect_to_mongo    ${MONGO_URI}    ${DB_NAME}

Disconnect From MongoDB
    Mongo.disconnect_from_mongo
