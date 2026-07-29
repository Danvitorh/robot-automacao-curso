***Settings ***
Documentation   Nesta pasta vamos configurar as keywords (ações/palavras chave) que serão utilizadas nos testes.

#Esta linha chamada Library importa as bibliotecas que irei utilizar no meu projeto
#Neste caso de projeto, estou utilizando a biblioteca Browser, pois é focada em interações com navegador web
Library         Browser

#Esta linha chamada Resource me permite importar váriaveis de outro arquivo
#Nesse caso, estou importanto as variáveis do arquivo config.robot, que são referentes a url, navegador, timeout e headless
Resource        ../variables/config.robot

***Keywords ***

Abrir Navegador e ir até o site
    #Esta documentation é uma descrição do que essa keyword faz
    [Documentation]    Esta keyword abre o navegador e vai até a url do site

    #Abre um navegador, utilizando as variaveis que definimos no arquivo config.robot
    New Browser            browser=${BROWSER}   headless=${HEADLESS} 
    #Abre uma nova aba no navegador e vai até o site/url que foi definido na variavel
    New Page               ${URL_BASE}
    #Define o tempo de espera na tela, para o robot encontrar o elemento que terá interação
    Set Browser Timeout    ${TIMEOUT}

Fechar Navegador
    [Documentation]   Essa keyword fecha o navegador do teste

    #Essa keyword fecha o navegador
    Close Browser

