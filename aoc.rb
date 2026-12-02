#!/usr/bin/env ruby

day = ARGV[0] || '01'
day = "0#{day}".slice(-2, 2)

part = ARGV[1] || 1

test = %w[t test].include?(ARGV[2])

input_file = test ? 'test-data.txt' : 'data.txt'

solution_file_name = File.join(Dir.pwd, "day-#{day}/solution-#{part}.rb")

@input_file_name = File.join(Dir.pwd, "day-#{day}", input_file)

require_relative(solution_file_name)