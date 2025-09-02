*** Settings *** 

Documentation    Suite de teste da aplicação WalkDog
Library         Browser    timeout=30s

*** Test Cases ***
Deve poder cadastrar um novo dog walker
    ${name}=    Set Variable    Brenda Maria
    ${email}=   Set Variable    brenda.maria@email.com
    ${cpf}=     Set Variable    577.888.530-03
    ${cep}=     Set Variable    50850-021
    ${numero}=  Set Variable    123
    ${complemento}=  Set Variable    Casa    
    ${address}=  Set Variable    Rua da Luta

    New Browser        browser=chromium     headless=False
    New Context
    New Page   https://walkdog.vercel.app/signup
    Wait For Elements State    form h1    visible
    Get Text    h1    ==    Faça seu cadastro

    Fill Text   css=input[name="name"]    ${name}
    Fill Text   css=input[name="email"]   ${email}
    Fill Text   css=input[name="cpf"]     ${cpf}
    Fill Text   css=input[name="cep"]     ${cep}
    Click       css=input[type=button][value$=CEP]
    Wait For Function    () => document.querySelector('input[name="addressStreet"]').value !== ''
    Get Property   css=input[name="addressStreet"]   value    ==    ${address}
    Fill Text   css=input[name="addressNumber"]  ${numero}
    Fill Text   css=input[name="addressDetails"]  ${complemento}



    Sleep    60s

    Take Screenshot

