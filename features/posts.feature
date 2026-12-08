# language: pt
Funcionalidade: Validar API de Postagens

  Cenário: Consultar uma postagem existente com sucesso
    Dado que eu tenha o endereço da API de postagens
    Quando eu consultar a postagem de id 1
    Então o código de resposta deve ser 200
    E o título da postagem não deve estar vazio

  Cenário: Criar uma nova postagem com sucesso
    Dado que eu tenha o endereço da API de postagens
    Quando eu enviar uma nova postagem com título "Teste QA" e corpo "Automação em Ruby"
    Então o código de resposta deve ser 201
    E o título retornado deve ser "Teste QA"
