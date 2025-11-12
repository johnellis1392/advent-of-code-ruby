module Aoc::Aoc2015
  class Day01
    # f=File.read('./input/2015/day01.txt')
    def parse(input)
      input.strip().chars.map{|c|c=='('?1:-1}
    end

    def part1(input)
      input.sum
    end

    def part2(input)
      input.scan{|s,i|s+1}
        .take_while{|i|i>=0}
        .size
    end
  end
end