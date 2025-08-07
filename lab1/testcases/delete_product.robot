*** Settings ***
Library     Collections
Library    ../resources/MongoDBLibrary.py
Variables       ../pageobject/variables.py

*** Test Cases ***
Delete Valid Product
    Connect To Mongo    ${MONGO_URI}    ${DB_NAME}
    ${id}=    Insert Product    {"title": "Socks", "price": 5.0, "description": "Comfortable socks", "category": "clothing", "image": "img", "rating": {"rate": 4.1, "count": 42}}
    ${deleted}=    Delete Product    ${id}
    Should Be Equal As Integers    ${deleted}    1

Delete Nonexistent Product
    Connect To Mongo    ${MONGO_URI}    ${DB_NAME}
    ${deleted}=    Delete Product    000000000000000000000000
    Should Be Equal As Integers    ${deleted}    0

Delete Malformed ID
    Connect To Mongo    ${MONGO_URI}    ${DB_NAME}
    Run Keyword And Expect Error    *    Delete Product    invalidid
