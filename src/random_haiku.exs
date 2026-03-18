letters = String.graphemes("ABCDEFGHIJKLMNÑOPQRSTUVWXYZ")
letter = Enum.random(letters)
dir = __DIR__
path = Path.join([dir, "..", "haikus", "#{letter}.txt"])

IO.puts("--- #{letter} ---")
IO.write(File.read!(path))
