class Array
  def scan
    return nil if self.empty?
    self.drop(1).reduce([self.first]) do |a, i|
      a << yield(a.last, i)
    end
  end
end
