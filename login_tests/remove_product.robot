*** Settings ***
Resource    resource.robot
Test Setup    Go To Login Page
Suite Setup   Open Browser To Login Page
Suite Teardown    Close Browser

*** Test Cases ***

Remove Product From Inventory Page
    Login With Valid User
    Add Product To Cart
    Remove Product From Inventory

Remove Product From Cart Page
    Login With Valid User
    Add Product To Cart
    Open Shopping Cart
    Remove Product From Inventory
    Cart Should Not Contain Product