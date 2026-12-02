require_relative './common.rb'

input = open(@input_file_name, 'r').read

input = Common.rearrange(input)

distance = Common.distance(input)

puts "Day 02, part 2: #{distance}"