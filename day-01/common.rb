module Common
  def self.count_array(input_file_name, last: true)
    input = open(input_file_name, 'r').readlines.map(&:strip).map(&:to_i)
  
    res = input.inject({}) do |obj, v|
      if obj[v]
        obj.merge!({v => obj[v] + 1})
      else
        obj.merge!({v => 1})
      end
    end.sort_by { |k, v| v }

    res = last ? res.last(3) : res.first(3)
    res.map { |k, v| k }
  end
end