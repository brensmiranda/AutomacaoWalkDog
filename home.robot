*** Settings ***
Documentation    Suite de teste da aplicação WalkDog
Library         Browser    timeout=30s

*** Test Cases ***
Validar que o usuário consegue acessar a página inicial
    New Browser        browser=chromium     headless=False
    New Context
    New Page   https://walkdog.vercel.app  
    Get Text    h1    ==    Cuidado e diversão em cada passo
    Take Screenshot    
