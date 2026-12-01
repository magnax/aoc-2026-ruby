require_relative './common.rb'

a, b, c = Common.count_array(@input_file_name, last: false)

puts "Day 01 part 2: #{a * b * c}"