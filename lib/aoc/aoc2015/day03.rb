require 'set'
module Aoc::Aoc2015
  class Day03
    # f=File.read('./input/2015/day03.txt')
    def parse(input)
      # TODO: Fix this
      d={?^=>[0,1],?v=>[0,-1],?<=>[-1,0],?>=>[1,0]}
    end

    # Part 1
    def part1(input)
      v=Set[]
      f.chars.map{|c|d[c]}.reduce([0,0]){|a,b|c=a.zip(b).map(&:sum);v.add(c);c}
      v.count
    end

    # Part 2
    def part2(input)
      v=Set[]
      a,b=[],[]
      t=->c{c.map{|i|d[i]}.reduce([0,0]){|a,b|c=a.zip(b).map(&:sum);v.add(c);c}}
      f.chars.zip(0..).map{|(c,i)|(i%2==0?a:b).push(c)}
      t.(a);t.(b)
      p v.count
    end
  end
end