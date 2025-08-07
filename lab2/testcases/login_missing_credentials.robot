*** Settings ***
Library    SeleniumLibrary
Resource   ../resources/common_keywords.robot
Variables  ../pageobject/variables.py

Suite Setup     Open CRM Browser

*** Test Cases ***
Login Should Fail With Missing Credentials :: Test d'échec de login sans identifiants
    Go To    ${CRM_URL}
    Wait Until Page Contains    Sign In
    Click Link    Sign In
    Wait Until Page Contains    Login
    # Ne pas remplir les champs
    Log    Skipping credentials intentionally
    Click Button  id=submit-id
    # Vérifie qu'on reste sur la page de login (le message ou le titre reste visible)
    Wait Until Page Contains    Login    timeout=10s
    Page Should Contain         Login
    Close Browser
