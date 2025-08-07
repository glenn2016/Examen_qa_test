*** Settings ***
Library     RequestsLibrary
Library     Collections
Variables    ../pageobjects/locator.py
Variables    ../pageobjects/variables.py
Suite Setup       Create Session    ebay    ${Locator.BASE_URL}    headers=${headers}

*** Variables ***
${headers}        Evaluate    json.load(open('resources/headers.json'))    json

*** Test Cases ***
Test List Fulfillments No Filter
    ${response}=    Get Request    ebay    ${Locator.GET_ALL}
    Should Be Equal As Integers    ${response.status_code}    200

Test List Fulfillments By Order
    ${response}=    Get Request    ebay    ${Locator.GET_ALL}    params={'orderId': '${Variables.TEST_ORDER_ID}'}
    Should Be Equal As Integers    ${response.status_code}    200