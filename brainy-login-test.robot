*** Settings ***
Library    SeleniumLibrary

*** Test Cases ***
Login
    Open Browser    url=https://platform.brainy.run/    browser=ff
    Maximize Browser Window

    Wait Until Element Is Visible    locator=//input[@id="email"]
    Input Text    locator=//input[@id="email"]    text=kira.kennedy@mail.ru

    Wait Until Element Is Visible    locator=//input[@id="password"]
    Input Password    locator=//input[@id="password"]    password=IvanKrimskiyj123!

    Sleep    3s

    Wait Until Element Is Visible    locator=//button[@type="submit"]
    Click Button    locator=//button[@type="submit"]

    Sleep    10s

    Close Browser
