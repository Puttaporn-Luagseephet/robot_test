*** Settings ***
Resource    resource.robot
Suite Setup    Open Browser To Login Page
Suite Teardown    Close Browser

*** Test Cases ***

Add Product To Cart
    Login With Valid User
    Add Product To Cart
    Open Shopping Cart
    Cart Should Contain Product