*** Settings ***
Library    SeleniumLibrary
Resource   ../resources/common_keywords.robot
Variables  ../pageobject/variables.py

Suite Setup     Open CRM Browser

*** Test Cases ***
Customers Page Should Display Multiple Customers

    Go To    ${CRM_URL}
    Wait Until Page Contains    Sign In
    Click Link    Sign In
    Wait Until Page Contains    Login

    Input Text    id=email-id    ${VALID_EMAIL}
    Input Text    id=password    ${VALID_PASSWORD}
    Click Button  id=submit-id

    Wait Until Page Contains    Our Happy Customers

    # Récupère toutes les lignes du tableau de clients (sauf l'en-tête)
    ${customers}=    Get WebElements    css=#customers tbody tr

    # Vérifie qu’il y a plus d’un client (donc au moins 2 lignes)
    ${row_count}=    Get Length    ${customers}
    Should Be True    ${row_count} > 1    Il doit y avoir plus d'un client affiché.

    Close Browser
