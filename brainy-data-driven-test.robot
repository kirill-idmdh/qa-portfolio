*** Settings ***
Library    SeleniumLibrary
Task Setup    Preconditions: Open Browser and Maximized
Task Teardown    Postconditions: Close Browser


*** Variables ***
${MAIL}    kira.kennedy@mail.ru
${PASS}    IvanKrimskiyj123!


*** Test Cases ***
Invalid Login Data Driven
    [Documentation]    Ввод невалидных логин или пароль с помощью Data Driven
    [Template]    Invalid Login

    # 1. Валидный пароль
    popopopopo@mail.ru    ${PASS}
    # 2. Валидный логин
    ${MAIL}    popopopopo
    # 3. Невалидные логин и пароль
    popopopopo@mail.ru    pepepepepepe


*** Keywords ***
Invalid Login
    [Documentation]    Ввод невалидных логин или пароль
    [Arguments]    ${mail}    ${pass}

    Wait Until Element Is Visible    locator=//input[@id="email"]
    Input Text    locator=//input[@id="email"]    text=${mail}

    Wait Until Element Is Visible    locator=//input[@id="password"]
    Input Password    locator=//input[@id="password"]    password=${pass}

    Click Button    locator=//button[@type="submit"]

    # Wait Until Element Is Visible    locator=//div[@class="mb-4 p-3 bg-red-500/10 border border-red-500/30 rounded-lg text-red-400 text-sm flex items-center gap-2"]

    Sleep    2s

Preconditions: Open Browser and Maximized

    Open Browser    url=https://platform.brainy.run/login    browser=ff
    Maximize Browser Window

Postconditions: Close Browser

    Close Browser
