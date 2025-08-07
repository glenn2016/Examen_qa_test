*** Settings ***
Library     Collections
Library    ../resources/MongoDBLibrary.py
Variables       ../pageobject/variables.py

*** Test Cases ***
Create Valid Product
    [Documentation]    Test insertion d'un produit valide
    Connect To Mongo    ${MONGO_URI}    ${DB_NAME}
    ${price}=    Convert To Number    109.95
    ${rating}=    Create Dictionary    rate=4.5    count=150
    ${product}=    Create Dictionary
    ...    title=Backpack
    ...    price=${109.95}
    ...    description=Bag
    ...    category=men's clothing
    ...    image=https://img.jpg
    ...    rating=${rating}
    ${id}=    Insert Product    ${product}
    Should Not Be Empty    ${id}

Create Product Missing Title
    [Documentation]    Test produit sans champ 'title'
    Connect To Mongo    ${MONGO_URI}    ${DB_NAME}
    ${product}=    Create Dictionary
    ...    price=100.0
    ...    description=No title
    ...    category=men's clothing
    Run Keyword And Expect Error    *    Insert Product    ${product}

Create Product With Invalid Price Type
    [Documentation]    Test produit avec prix en string
    Connect To Mongo    ${MONGO_URI}    ${DB_NAME}
    ${product}=    Create Dictionary
    ...    title=Test
    ...    price=invalid
    ...    description=bad price
    ...    category=men's clothing
    Run Keyword And Expect Error    *    Insert Product    ${product}