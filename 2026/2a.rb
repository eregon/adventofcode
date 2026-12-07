road = "roygbv".chars.cycle
road.next
way = $<.gets.chomp
distance = 0
way.each_char { |waypoint|
  begin
    distance += 1
  end until road.next == waypoint
}
p distance
