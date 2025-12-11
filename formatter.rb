class Formatter
  TYPE_STYLES = {
    "fire"     => ["\e[31m", "🔥"],
    "water"    => ["\e[34m", "💧"],
    "grass"    => ["\e[32m", "🌿"],
    "electric" => ["\e[33m", "⚡"],
    "rock"     => ["\e[90m", "🪨"],
    "ground"   => ["\e[33m", "⛰️"],
    "psychic"  => ["\e[35m", "🔮"],
    "ghost"    => ["\e[95m", "👻"],
    "poison"   => ["\e[35m", "☠️"],
    "bug"      => ["\e[92m", "🐛"],
    "ice"      => ["\e[36m", "❄️"],
    "dragon"   => ["\e[34m", "🐉"],
    "dark"     => ["\e[90m", "🌑"],
    "fairy"    => ["\e[95m", "✨"],
    "steel"    => ["\e[37m", "🛡️"],
    "fighting" => ["\e[31m", "🥊"],
    "normal"   => ["\e[37m", "🔘"]
  }.freeze

  def self.format(pokemon)
    return "❌ Pokémon não encontrado." if pokemon.nil?

    name   = pokemon["name"]
    id     = pokemon["id"]
    types = pokemon["types"].map do |t|
      type_name = t["type"]["name"]
      color, emoji = TYPE_STYLES[type_name] || ["\e[37m", "❓"]
      formatted = type_name.split("-").map(&:capitalize).join(" ")
      "#{color}#{emoji} #{formatted}\e[0m"
        end.join(", ")
    height_m = pokemon["height"] / 10.0
    weight_kg = pokemon["weight"] / 10.0
    stats = pokemon["stats"].map do |s|
      nome = s["stat"]["name"].split("-").map(&:capitalize).join(" ")
      "#{nome}: #{s["base_stat"]}"
      end.join("\n  ")

    <<~OUTPUT
    ----------------------------------
    🟡 Quem é esse pokémon? #{name.capitalize}
    🔵 ID: #{id}
    🟣 Tipos: #{types.capitalize} //usa types.capitalize, mas types já está formatado com cores/emojis; isso pode quebrar a formatação.
    🟢 Altura: #{height_m} M
    🟠 Peso: #{weight_kg} Kg

    🔴 Atributos:
      #{stats}
    ----------------------------------
    OUTPUT
  end
end
