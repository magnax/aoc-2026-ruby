require_relative './common.rb'

coords = Common.make_coords(@input_file_name)

squares = Common.count_straight_squares(coords)
squares += Common.count_skewed_squares(coords)

puts "Day 03, part 2: #{squares}"