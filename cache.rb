require "json"

class Cache
  CACHE_DIR = "cache"

  def initialize
    Dir.mkdir(CACHE_DIR) unless Dir.exist?(CACHE_DIR)
  end

  def read(key)
    path = File.join(CACHE_DIR, "#{key}.json")
    return nil unless File.exist?(path)

    JSON.parse(File.read(path))
  rescue
    nil
  end

  def write(key, data)
    path = File.join(CACHE_DIR, "#{key}.json")
    File.write(path, JSON.pretty_generate(data))
  end
end
