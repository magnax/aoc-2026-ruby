require_relative './common.rb'

a, b, c = Common.count_array(@input_file_name, last: true)

puts "Day 01 part 1: #{a * b * c}"
