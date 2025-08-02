*** Variables ***
${BASE_URL}       https://api.sandbox.ebay.com/sell/fulfillment/v1
${AUTH_TOKEN}     Bearer YOUR_OAUTH_TOKEN_HERE
${HEADERS}        {"Authorization": "${AUTH_TOKEN}", "Content-Type": "application/json"}
