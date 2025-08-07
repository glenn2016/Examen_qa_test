*** Settings ***
Library    SeleniumLibrary
Resource   ../resources/common_keywords.robot
Variables  ../pageobject/variables.py

Suite Setup    Open CRM Browser

*** Test Cases ***
Should Be Able To Add New Customer

    Go To    ${CRM_URL}
    Wait Until Page Contains    Sign In
    Click Link    Sign In
    Wait Until Page Contains    Login

    Input Text    id=email-id     ${VALID_EMAIL}
    Input Text    id=password     ${VALID_PASSWORD}
    Click Button  id=submit-id

    Wait Until Page Contains    Our Happy Customers

    # C'est ici qu'on corrige le selecteur
    Wait Until Element Is Visible    id=new-customer    timeout=10s
    Click Element    id=new-customer
    Wait Until Page Contains    Add Customer

    Input Text    id=EmailAddress      test.user@example.com
    Input Text    id=FirstName         Test
    Input Text    id=LastName          User
    Input Text    id=City              Lyon

    Select From List By Index    id=StateOrRegion    2
    Select Radio Button    gender    male
    Select Checkbox    name=promos-name

    Click Button    xpath=//button[contains(@class, "btn-primary") and @type="submit"]

    Wait Until Page Contains    Success! New customer added.


    Close Browser