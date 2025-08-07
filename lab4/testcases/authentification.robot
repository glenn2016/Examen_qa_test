# testcases/authentification.robot
*** Settings ***
Library           AppiumLibrary

Variables    ../pageobject/variables.py
Resource     ../resources/authentification.robot


Suite Setup    Run Keyword    Open Application MyApp


*** Test Cases ***
Open Application and Login
    [Tags]     "init"
    Enter username
    Enter password
    Log In