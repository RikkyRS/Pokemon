# Pokémon CLI

■ Projeto: Pokémon Info CLI (Ruby)

■ Objetivos de aprendizado
   • Ler entrada do usuário (STDIN)
   • Manipular strings (split, strip, downcase)
   • Fazer requisições HTTP (com biblioteca padrão ou gem)
   • Interpretar JSON
   • Trabalhar com hashes e arrays
   • Tratar erros (404, timeouts, nomes inválidos)
   • Formatar e imprimir informações no terminal
   • Organizar código em métodos e arquivos
   • (Opcional) Escrever testes simples

■ História do usuário
   Como usuário, quero digitar uma lista de nomes de Pokémon separados por vírgulas (ex:
   pikachu, bulbasaur, charizard) e ver na tela um resumo de informações sobre cada um.

■ Requisitos mínimos (MVP)
   • Entrada e leitura: pedir nomes separados por vírgula.
   • Normalizar os nomes: separar, limpar e padronizar.
   • Buscar informações: acessar a API https://pokeapi.co/api/v2/pokemon/{nome}.
   • Exibir resultados formatados: nome, id, tipos, altura, peso e atributos.
   • Tratar erros: nomes inválidos e falhas de rede não devem travar o programa.
   • Regra de ouro: o app nunca deve travar com entradas erradas.

■ Estrutura sugerida
   • pokemon_cli/
   • Gemfile
   • README.md
   • lib/
   • pokemon_client.rb
   • formatter.rb
   • pokemon_cli.rb

■ Critérios de aceitação
   • Lê corretamente uma lista de nomes.
   • Mostra dados formatados.
   • Trata erros de rede e Pokémon inexistente.
   • Código limpo e organizado.
   • (Opcional) Realiza pelo menos um desafio extra.

■ Desafios extras (para ir além)
   • Melhorar a saída: adicionar cores, emojis ou bordas.
   • Converter unidades: altura em metros e peso em kg.
   • Concorrência: buscar vários Pokémon com threads.
   • Cache simples: salvar resultados em arquivos locais.
   • Filtros e ordenação: permitir ordenar por nome, ID ou velocidade.
   • Parâmetros de linha de comando: aceitar argumentos diretos.
   • Testes automatizados: usar RSpec.
   • Versão como Gem: criar CLI instalável.
■ Hints (pesquisas sugeridas)

   • O que é uma API?
   • O que é uma API REST?
   • O que é JSON?
   • Como fazer requisições HTTP em Ruby.
   • Ruby Net::HTTP exemplos.
   • Como usar JSON.parse.
   • Como dividir e limpar strings em Ruby.
   • Como tratar erros com rescue em Ruby.
   • Como percorrer arrays e hashes em Ruby.
   • Como instalar e usar gems em Ruby.
   • O que é o endpoint /api/v2/pokemon/{name} da PokéAPI
## Como usar

1. Instale dependências:
   ```bash
   bundle install
