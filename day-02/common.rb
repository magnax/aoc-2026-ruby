module Common
  PATTERN = 'roygbv'
  START = 'r'
  VALUES = {
    'r' => 1,
    'v' => 2,
    'b' => 3,
    'g' => 4,
    'y' => 5,
    'o' => 6
  }

  def self.rearrange(input)
    rev_values = VALUES.to_a.map { |a| [a[1].to_s, a[0]] }.to_h

    input.gsub(/[#{PATTERN}]/, VALUES).split('').sort.join('').gsub(/[123456]/, rev_values)
  end

  def self.distance(input, start = START)
    input.split('').reduce(0) do |dist, i|
      if i == start
        x = PATTERN.length
      else
        x = (PATTERN.length + (PATTERN.index(i) - PATTERN.index(start))) % PATTERN.length
      end
      start = i
      dist += x
    end
  end  
end