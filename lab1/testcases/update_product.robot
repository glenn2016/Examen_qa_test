*** Settings ***
Library     Collections
Library    ../resources/MongoDBLibrary.py
Variables       ../pageobject/variables.py

*** Test Cases ***
Update Product Price
    Connect To Mongo    ${MONGO_URI}    ${DB_NAME}
    ${id}=    Insert Product    {"title": "bisket nike", "price": 15.0, "description": "Hat desc", "category": "accessories", "image": "img", "rating": {"rate": 3, "count": 30}}
    ${count}=    Update Product Price    ${id}    18.0
    Should Be Equal As Integers    ${count}    1

Update With Invalid ID
    Connect To Mongo    ${MONGO_URI}    ${DB_NAME}
    ${count}=    Update Product Price    000000000000000000000000    20.0
    Should Be Equal As Integers    ${count}    0

Update Malformed ID
    Connect To Mongo    ${MONGO_URI}    ${DB_NAME}
    Run Keyword And Expect Error    *    Update Product Price    notanid    20.0
