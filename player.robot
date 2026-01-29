*** Settings ***
Library    Browser

*** Test Cases ***
Deve tocar uma música no Parodify
    New Browser    browser=chromium    headless=False
    New Page       https://parodify.vercel.app/
    Get Text       css=.logged-user   contains    Fernando Papito

    ${musica}  Set Variable    Bughium
    ${play}     Set Variable    xpath=//div[contains(@class, "song")]//h6[text()=${musica}]/..//button[contains(@class, "play")]
    ${pause}    Set Variable    xpath=//div[contains(@class, "song")]//h6[text()=${musica}]/..//button[contains(@class, "pause")]

    Tocar música  ${play}
    Pausar música  ${play}    ${pause}

*** Keywords ***
Tocar música
    [Arguments]    ${play}
    Click         ${play}

Pausar música
    [Arguments]    ${play}    ${pause}
    Wait For Elements State    ${pause}    visible    timeout=5s
    Click         ${pause}