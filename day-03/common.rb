module Common
  def self.make_coords(input_file_name)
    input = open(input_file_name, 'r').readlines.map(&:strip)

    coords = []

    input.each_with_index do |line, y|
      line.split('').each_with_index do |char, x|
        next if char == '.'

        coords << { x: x, y: y}
      end
    end

    coords
  end

  def self.count_straight_squares(coords)
    squares = 0
    coords.each do |coord|
      line_items = coords.filter { |c| c[:y] == coord[:y] && c[:x] > coord[:x] }
      line_items.each do |line_item|
        dist = line_item[:x] - coord[:x]
        left_down = coords.find { |c| (c[:x] == coord[:x]) && (c[:y] == coord[:y] + dist) }
        next if left_down.nil?

        right_down = coords.find { |c| (c[:x] == coord[:x] + dist) && (c[:y] == line_item[:y] + dist) }
        
        squares += 1 if right_down
      end
    end

    squares
  end

  def self.count_skewed_squares(coords)
    squares = 0
    coords.each do |left_up_corner|
      next if left_up_corner[:x] == 0

      right_up_corners = coords.filter { |c| c[:y] > left_up_corner[:y] && c[:x] > left_up_corner[:x] }
      right_up_corners.each do |right_up_corner|
        dist = { 
          x: right_up_corner[:x] - left_up_corner[:x],
          y: right_up_corner[:y] - left_up_corner[:y]
        }

        # reduce number of searched coords (unfortunately it doesn't help much)
        cf = coords.filter { |c| c[:x] == left_up_corner[:x] - dist[:y] }
        
        left_down_corner = cf.find do |c|
          (c[:x] == left_up_corner[:x] - dist[:y]) && 
          (c[:y] == left_up_corner[:y] + dist[:x])
        end
        
        next if left_down_corner.nil?
        
        # reduce number of searched coords (unfortunately it doesn't help much)
        cf = coords.filter do |c| 
          (c[:y] >= left_down_corner[:y]) && (c[:x] == left_down_corner[:x] + dist[:x])
        end
        
        right_down_corner = cf.find do |c| 
          (c[:x] == left_down_corner[:x] + dist[:x]) && 
          (c[:y] == left_down_corner[:y] + dist[:y])
        end
        
        squares += 1 if right_down_corner
      end
    end

    squares
  end
end