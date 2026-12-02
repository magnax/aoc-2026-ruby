require_relative './common.rb'

input = open(@input_file_name, 'r').read

distance = Common.distance(input)

puts "Day 02, part 1: #{distance}"