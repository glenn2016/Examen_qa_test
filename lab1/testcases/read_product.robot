*** Settings ***
Library     Collections
Library    ../resources/MongoDBLibrary.py
Variables       ../pageobject/variables.py


*** Test Cases ***
Read Existing Product
    Connect To Mongo    ${MONGO_URI}    ${DB_NAME}
    ${id}=    Insert Product    {"title": "Watch", "price": 59.99, "description": "Smart watch", "category": "electronics", "image": "https://img.jpg", "rating": {"rate": 4, "count": 100}}
    ${result}=    Get Product By Id    ${id}
    Should Be Equal    ${result["title"]}    Watch

Read Nonexistent Product
    Connect To Mongo    ${MONGO_URI}    ${DB_NAME}
    ${result}=    Get Product By Id    000000000000000000000000
    Should Be Equal    ${result}    ${None}

Read Malformed ID
    Connect To Mongo    ${MONGO_URI}    ${DB_NAME}
    Run Keyword And Expect Error    *    Get Product By Id    abc123
