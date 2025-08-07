*** Settings ***
Library    SeleniumLibrary
Resource   ../resources/common_keywords.robot
Variables  ../pageobject/variables.py

Suite Setup     Open CRM Browser

*** Test Cases ***
Should Be Able To Cancel Adding New Customer

    Go To    ${CRM_URL}
    Wait Until Page Contains    Sign In
    Click Link    Sign In
    Wait Until Page Contains    Login

    Input Text    id=email-id     ${VALID_EMAIL}
    Input Text    id=password     ${VALID_PASSWORD}
    Click Button  id=submit-id

    Wait Until Page Contains    Our Happy Customers

    Click Element    id=new-customer
    Wait Until Page Contains    Add Customer

    #  Cliquer sur le bouton/lien Cancel
    Click Link    Cancel

    #  Vérifier qu'on revient bien sur la page des clients
    Wait Until Page Contains    Our Happy Customers

    Close Browser
