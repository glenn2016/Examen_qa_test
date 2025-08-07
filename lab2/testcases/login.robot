*** Settings ***
Library     SeleniumLibrary
Variables   ../pageobject/variables.py
Resource    ../resources/common_keywords.robot

Suite Setup     Open CRM Browser
Suite Teardown  Close Browser

*** Test Cases ***
Login Should Succeed With Valid Credentials
    [Documentation]    Test de connexion avec des identifiants valides
    Go To    ${CRM_URL}
    Wait Until Page Contains    Sign In
    Click Link    Sign In

    Wait Until Page Contains    Login
    Wait Until Element Is Visible    id=email-id    timeout=20s

    Input Text    id=email-id       ${VALID_EMAIL}
    Input Text    id=password       ${VALID_PASSWORD}
    Click Button  id=submit-id

    Wait Until Page Contains    Our Happy Customers    timeout=20s
    Page Should Contain         Our Happy Customers

    Close Browser
