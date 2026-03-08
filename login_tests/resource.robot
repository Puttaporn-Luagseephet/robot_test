*** Settings ***
Documentation     A resource file with reusable keywords and variables.
Library           SeleniumLibrary

*** Variables ***
${SERVER}             saucedemo.com
${BROWSER}            Chrome
${VALID USER}         standard_user
${VALID PASSWORD}     secret_sauce
${LOGIN URL}          https://www.${SERVER}
${WELCOME URL}        https://www.${SERVER}/inventory.html
${ERROR URL}          https://www.${SERVER}

*** Keywords ***

Open Browser To Login Page
    Open Browser    ${LOGIN URL}    ${BROWSER}
    Maximize Browser Window
    Login Page Should Be Open

Login Page Should Be Open
    Title Should Be    Swag Labs
    Wait Until Page Contains Element    id=user-name    10s

Go To Login Page
    Go To    ${LOGIN URL}
    Login Page Should Be Open

Input Username
    [Arguments]    ${username}
    Input Text    id=user-name    ${username}

Input Password
    [Arguments]    ${password}
    Input Text    id=password    ${password}

Submit Credentials
    Click Button    id=login-button

Login With Valid User
    Input Username    ${VALID USER}
    Input Password    ${VALID PASSWORD}
    Submit Credentials
    Welcome Page Should Be Open

Welcome Page Should Be Open
    Wait Until Location Contains    /inventory.html    10s
    Location Should Be    ${WELCOME URL}
    Title Should Be    Swag Labs

Login Should Have Failed
    Wait Until Location Is          ${ERROR URL}    10s
    Wait Until Page Contains Element    css=[data-test="error"]    10s


############################
# Inventory Page Keywords
############################

Add Product To Cart
    Click Button    id=add-to-cart-sauce-labs-backpack

Remove Product From Inventory
    Click Button    id=remove-sauce-labs-backpack

Open Shopping Cart
    Click Element    class=shopping_cart_link
    Wait Until Page Contains    Your Cart

Cart Should Contain Product
    Page Should Contain    Sauce Labs Backpack

Cart Should Not Contain Product
    Page Should Not Contain    Sauce Labs Backpack


############################
# Sorting Keywords
############################

Sort Products By Name A To Z
    Wait Until Element Is Visible    class=product_sort_container
    Select From List By Label    class=product_sort_container    Name (A to Z)

Sort Products By Name Z To A
    Select From List By Label    class=product_sort_container    Name (Z to A)

Sort Products By Price Low To High
    Select From List By Label    class=product_sort_container    Price (low to high)

Sort Products By Price High To Low
    Select From List By Label    class=product_sort_container    Price (high to low)