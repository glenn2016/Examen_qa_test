*** Settings ***
Library    SeleniumLibrary
Variables  ../pageobject/variables.py

*** Keywords ***
Open CRM Browser
    [Documentation]    Ouvre le navigateur et maximise la fenêtre
    Open Browser    about:blank    ${BROWSER}
    Maximize Browser Window
    Set Selenium Speed    0.5s
    Set Selenium Timeout  10s

Close All Browsers
    [Documentation]    Ferme tous les navigateurs
    Close All Browsers