require_relative '../util'

class WordPass
  def self.parse(text)
    lines = text.lines(chomp: true)
    seed = lines[0].split(': ')[1]
    start = lines[1].split(': ')[1].to_i
    length = lines[2].split(': ')[1].to_i
    new(seed, start, length)
  end

  def initialize(seed, start, length)
    @seed, @start, @length = seed, start, length
  end

  attr :seed, :start, :length

  def password(offset = 0)
    extended = seed.dup
    step = 1
    until extended.length >= start + offset + length do
      extended << extended[step - 1, step].reverse
      step += 1
    end
    extended[start + offset - 1, length]
  end
end

if defined? DATA
  input = DATA.read
  obj = WordPass.parse(input)
  puts obj.password
end

__END__
Seed: bvkfpthd
Password start: 1392
Password length: 16
