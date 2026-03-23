*** Settings ***
Library    Selenium2Library
Library    Collections
Resource    Loginkeywords.robot


*** Test Cases ***
Login Correctly
    Go on website
    Click Element    id:login-link
    Input Text    id:email    pozsar.daniel.benjamin@diak.szbi-pg.hu
    Input Password    id:password        Password
    Click Button    id:login-button
    Sleep    2s
    Close Browser

Login with bad password
    Go on website
    Click Element    id:login-link
    Input Text    id:email    pozsar.daniel.benjamin@diak.szbi-pg.hu
    Input Password    id:password        BadPassword
    Click Button    id:login-button
    Sleep    2s
    Close Browser

Login with bad email
    Go on website
    Click Element    id:login-link
    Input Text    id:email    lol@gmail.com
    Input Password    id:password        Password
    Click Button    id:login-button
    Page Should Contain    Invalid email or password. 
    Sleep    2s
    Close Browser

Login with no data
    Go on website
    Click Element    id:login-link
    Click Button    id:login-button
    Page Should Contain    Töltse ki ezt a mezőt. 
    Sleep    2s
    Close Browser

*** Test Cases ***
New car
    Go on website
    Click Element    id:login-link
    Input Text    id:email    pozsar.daniel.benjamin@diak.szbi-pg.hu
    Input Password    id:password        Password
    Click Button    id:login-button
    Sleep    2s
    Click Element    id:cars-navbarlink
    Click Button   class:add-button 
    Input Text     id:brand    Toyota
    Input Text    id:model    Corolla
    Input Text    id:licensePlate    ABC123
    Click Button    class:submit-button

Delete car
    Go on website
    Click Element    id:login-link
    Input Text    id:email    pozsar.daniel.benjamin@diak.szbi-pg.hu
    Input Password    id:password        Password
    Click Button    id:login-button
    Sleep    2s
    Click Element    id:cars-navbarlink
    Click Button   class:add-button 
    Input Text     id:brand    Toyota
    Input Text    id:model    Corolla
    Input Text    id:licensePlate    ABC123
    Click Button    class:submit-button
    Sleep    2s
    Click Button    class:delete-button