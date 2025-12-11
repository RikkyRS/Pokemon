require_relative "./lib/pokemon_client"
require_relative "./lib/formatter"
#lib?

class PokemonCLI
  def initialize
    @client = PokemonClient.new
  end

  def run
    puts "Digite nomes de Pokémon separados por vírgula:"
    input = gets.chomp

    names = normalize_names(input)

    results = []

    names.each do |name|
      puts " Buscando dados de '#{name}'..."
      data = @client.fetch(name)

      if data.nil?
        puts "Pokémon '#{name}' não encontrado! "
        next
      end

      results << [name, data]
    end

    puts "Como deseja ordenar os resultados?"
    puts "1 - Nome"
    puts "2 - ID"
    puts "3 - Velocidade"
    print "> "
    choice = gets.chomp.to_i

    results = sort_results(results, choice)

    results.each do |_, data|
      puts Formatter.format(data)
    end
  end

  private

  def normalize_names(input)
    return [] if input.nil? || input.strip.empty?

    input.split(",")
         .map(&:strip)
         .reject(&:empty?)
  end

  def sort_results(results, choice)
    case choice
    when 1
      results.sort_by! { |_, data| data["name"] }
    when 2
      results.sort_by! { |_, data| data["id"] }
    when 3
      results.sort_by! do |_, data|
        data["stats"].find { |s| s["stat"]["name"] == "speed" }["base_stat"]
      end.reverse
    else
      results
    end
  end
end

PokemonCLI.new.run
