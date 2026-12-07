program = $<.gets.chomp
available = program.chars.tally
road = "roygbv" * program.size * 6
start = 0
until available.empty?
  start, c = available.keys.map { |it|
    [road.index(it, start+1), it]
  }.max
  if (available[c] -= 1) == 0
    available.delete c
  end
end
p start
