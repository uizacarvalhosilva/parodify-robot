*** Settings ***
Library    Browser    jsextension=${EXECDIR}/resources/module.js

*** Test Cases ***
Deve tocar uma música no Parodify
    New Browser    browser=chromium    headless=False
    New Page       about:blank
    Mock My Song
    Go to          https://parodify.vercel.app/
    Get Text       css=.logged-user   contains    Fernando Papito

    ${musica}    Set Variable    Smells Like Test Script
    ${play}      Set Variable    xpath=//div[contains(@class, "song")]//h6[text()="${musica}"]/..//button[contains(@class, "play")]
    ${pause}     Set Variable    xpath=//div[contains(@class, "song")]//h6[text()="${musica}"]/..//button[contains(@class, "pause")]

    Tocar música   ${play}     ${musica}     ${pause}
    Pausar música  ${play}     ${musica}     ${pause}

*** Keywords ***
Tocar música
    [Arguments]    ${play}     ${musica}     ${pause}
    Wait For Elements State    ${play}    visible    timeout=2s
    Click         ${play}
    #validar se a música está tocando
    Wait For Elements State    ${pause}    visible    timeout=2s

Pausar música
    [Arguments]   ${play}    ${musica}    ${pause}
    #validar se a música está tocando
    Wait For Elements State    ${pause}    visible    timeout=7s
    Click         ${pause}