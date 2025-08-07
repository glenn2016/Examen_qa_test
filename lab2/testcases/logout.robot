*** Settings ***
Library    SeleniumLibrary
Resource   ../resources/common_keywords.robot
Variables  ../pageobject/variables.py

Suite Setup    Open CRM Browser

*** Test Cases ***
Should Be Able To Log Out

    Go To    ${CRM_URL}
    Wait Until Page Contains    Sign In
    Click Link    Sign In
    Wait Until Page Contains    Login

    Input Text    id=email-id    ${VALID_EMAIL}
    Input Text    id=password     ${VALID_PASSWORD}
    Click Button  id=submit-id

    Wait Until Page Contains    Our Happy Customers

    Click Link    Sign Out
    Wait Until Page Contains    Sign In

    Close Browser
