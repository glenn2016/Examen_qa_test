*** Settings ***
Library    RequestsLibrary
Library     Collections
Variables    ../pageobjects/locator.py   # Update this path if the file exists elsewhere, or replace with the correct path to your variables file
Suite Setup    Create Session    ebay    ${Locator.BASE_URL}    headers=${headers}

*** Variables ***
${headers}        Evaluate    json.load(open('resources/headers.json'))    json
${payload_success}    Evaluate    json.load(open('resources/payloads/create_fulfillment_success.json'))    json
${payload_error}      Evaluate    json.load(open('resources/payloads/create_fulfillment_error.json'))      json

*** Test Cases ***
Test Create Fulfillment Success
    [Documentation]    Scénario passant: code 201 attendu
    ${response}=    Post Request    ebay    ${Locator.CREATE}    json=${payload_success}    headers=${headers}
    Should Be Equal As Integers    ${response.status_code}    201
    ${body}=    To Json    ${response.content}
    Dictionary Should Contain Key    ${body}    fulfillmentId

Test Create Fulfillment Failure
    [Documentation]    Scénario non passant: code 400 attendu
    ${response}=    Post Request    ebay    ${Locator.CREATE}    json=${payload_error}    headers=${headers}
    Should Be Equal As Integers    ${response.status_code}    400