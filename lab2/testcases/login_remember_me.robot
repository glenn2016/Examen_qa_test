*** Settings ***
Library         SeleniumLibrary
Resource        ../resources/common_keywords.robot
Variables       ../pageobject/variables.py

Suite Setup     Open CRM Browser
Suite Teardown  Close Browser

*** Test Cases ***
Remember Me Should Persist Email Address :: Vérifie que la case "Remember Me" garde l'email

    Go To                             ${CRM_URL}
    Wait Until Page Contains          Sign In
    Click Link                        Sign In
    Wait Until Page Contains          Login

    Input Text                        id=email-id        ${VALID_EMAIL}
    Input Text                        id=password     ${VALID_PASSWORD}
    Select Checkbox                   id=remember
    Click Button                      id=submit-id

    Wait Until Page Contains          Our Happy Customers
    Click Link                        Sign Out

    Wait Until Page Contains          Sign In
    Click Link                        Sign In
    Wait Until Element Is Visible     id=email-id

    # On attend que le navigateur ait pré-rempli le champ
    Sleep                             2s

    ${email_value}=                   Get Value          id=email-id
    Log To Console                    Valeur du champ email: ${email_value}
    Should Be Equal                   ${email_value}     ${VALID_EMAIL}