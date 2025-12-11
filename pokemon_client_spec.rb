require_relative "../lib/pokemon_client"

RSpec.describe PokemonClient do
  it "busca um Pokémon existente" do
    client = PokemonClient.new
    result = client.fetch("pikachu")

    expect(result).not_to be_nil
    expect(result["name"]).to eq("pikachu")
  end

  it "retorna nil para Pokémon inexistente" do
    client = PokemonClient.new
    result = client.fetch("naoexiste12345")

    expect(result).to be_nil
  end
end
