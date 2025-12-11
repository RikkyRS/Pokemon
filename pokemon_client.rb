require "httparty"
require "json"
require_relative "cache"

class PokemonClient
  BASE_URL = "https://pokeapi.co/api/v2/pokemon/".freeze

  def initialize
    @cache = Cache.new
  end

  def fetch(name)
    key = name.downcase

    cached = @cache.read(key)
    return cached if cached

    response = HTTParty.get("#{BASE_URL}#{key}")
    return nil if response.code != 200

    data = JSON.parse(response.body)

    @cache.write(key, data)
    #aplicar tratamento de erros de timeouts e erros de rede (ex: Timeout::Error, Net::OpenTimeout, Net::ReadTimeout, etc.).

    data
  end
end
