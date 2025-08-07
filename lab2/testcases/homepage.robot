*** Settings ***
Library    SeleniumLibrary
Resource   ../resources/common_keywords.robot
Variables  ../pageobject/variables.py

Suite Setup     Open CRM Browser
Suite Teardown  Run Keyword And Ignore Error    Close All Browsers

*** Test Cases ***
Verify Home Page Loads Successfully
    Go To    ${CRM_URL}
    Wait Until Page Contains    Customers Are Priority One
    Page Should Contain         Customers Are Priority One