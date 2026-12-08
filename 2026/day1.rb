def read_numbers(file)
  File.readlines(file, chomp: true).reject(&:empty?).map(&:to_i)
end

def most_frequent(numbers, n = 3)
  numbers.tally.max_by(n) { |_, count| count }.map(&:first)
end

def least_frequent(numbers, n = 3)
  numbers.tally.min_by(n) { |_, count| count }.map(&:first)
end

numbers = read_numbers(File.join(__dir__, 'data', 'day1.txt'))
top = most_frequent(numbers)
p top
p top.reduce(:*)
least = least_frequent(numbers)
p least
p least.reduce(:*)
