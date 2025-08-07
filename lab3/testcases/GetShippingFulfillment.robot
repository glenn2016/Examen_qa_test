*** Settings ***
Library     RequestsLibrary
Library     Collections
Variables    ../pageobjects/locator.py
Variables    ../pageobjects/variables.py
Suite Setup       Create Session    ebay    ${Locator.BASE_URL}    headers=${headers}

*** Variables ***
${headers}        Evaluate    json.load(open('resources/headers.json'))    json
${valid_id}      ${Variables.TEST_ORDER_ID}
${invalid_id}    ${Variables.INVALID_ORDER_ID}

*** Test Cases ***
Test Get Fulfillment Success
    ${response}=    Get Request    ebay    ${Locator.GET_ONE.format(fulfillment_id=${valid_id})}
    Should Be Equal As Integers    ${response.status_code}    200

Test Get Fulfillment Failure
    ${response}=    Get Request    ebay    ${Locator.GET_ONE.format(fulfillment_id=${invalid_id})}
    Should Be True    ${response.status_code} >= 400