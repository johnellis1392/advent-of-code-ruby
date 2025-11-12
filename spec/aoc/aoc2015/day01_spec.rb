require 'aoc/aoc2015/day01.rb'

RSpec.describe Aoc::Aoc2015::Day01 do
  let(:day) { described_class.new() }

  describe 'parse' do
    it '"(((" => [1,1,1]' do
      expect(day.parse('(((')).to eq([1,1,1])
    end
    it '")))" => [-1,-1,-1]' do
      expect(day.parse(')))')).to eq([-1,-1,-1])
    end
  end

  describe 'part1' do
    it '"(((" => 3' do
      i = day.parse('(((')
      expect(day.part1(i)).to eq(3)
    end
  end
end
