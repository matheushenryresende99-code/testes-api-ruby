Dado('que eu tenha o endereço da API de postagens') do
  @url = 'https://jsonplaceholder.typicode.com/posts'
end

Quando('eu consultar a postagem de id {int}') do |id|
  @resposta = HTTParty.get("#{@url}/#{id}")
end

Então('o código de resposta deve ser {int}') do |codigo|
  expect(@resposta.code).to eq(codigo)
end

Então('o título da postagem não deve estar vazio') do
  expect(@resposta['title']).not_to be_empty
end

Quando('eu enviar uma nova postagem com título {string} e corpo {string}') do |titulo, corpo|
  @resposta = HTTParty.post(
    @url,
    body: { title: titulo, body: corpo, userId: 1 }.to_json,
    headers: { 'Content-Type' => 'application/json' }
  )
end

Então('o título retornado deve ser {string}') do |titulo_esperado|
  expect(@resposta['title']).to eq(titulo_esperado)
end
