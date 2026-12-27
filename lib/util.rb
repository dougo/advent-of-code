# These first four methods are shamelessly stolen from ActiveSupport!

module Enumerable
  # Convert to a hash, computing the indices with a given block.
  def index_by
    map { |x| [yield(x), x] }.to_h
  end
end

class Object
  def in?(things)
    things.include?(self)
  end
end

class String
  BLANK_RE = /\A[[:space:]]*\z/
  def blank?
    empty? || BLANK_RE.match?(self)
  end
end

class Array
  def split(value = nil, &block)
    arr = dup
    result = []
    if block_given?
      while (idx = arr.index(&block))
        result << arr.shift(idx)
        arr.shift
      end
    else
      while (idx = arr.index(value))
        result << arr.shift(idx)
        arr.shift
      end
    end
    result << arr
  end
end

Position = Data.define(:row, :col) do
  def move(dir, dist=1) = self.class[row + dir.drow * dist, col + dir.dcol * dist]
  def neighbors = DIRECTIONS_CLOCKWISE.map { move(_1) }
  def all_8_neighbors = ALL_8_DIRECTIONS_CLOCKWISE.map { move(it) }
  def -(pos) = self.class[row - pos.row, col - pos.col]
  def *(scalar) = self.class[row * scalar, col * scalar]
  def to_s = "[#{row},#{col}]"
  def inspect = to_s
end

Direction = Data.define(:drow, :dcol) do
  def turn(delta)
    i = DIRECTIONS_CLOCKWISE.index(self)
    DIRECTIONS_CLOCKWISE[(i + delta) % 4]
  end

  def turn_left = turn(-1)
  def turn_right = turn(+1)

  def -@ = self.class[-drow, -dcol]

  def to_s = "#{drow},#{dcol}"
end

NORTH = Direction[-1,0]
SOUTH = Direction[1,0]
EAST = Direction[0,1]
WEST = Direction[0,-1]

DIRECTIONS_CLOCKWISE = [NORTH, EAST, SOUTH, WEST]

NORTHWEST = Direction[-1,-1]
NORTHEAST = Direction[-1,1]
SOUTHEAST = Direction[1,1]
SOUTHWEST = Direction[1,-1]

ALL_8_DIRECTIONS_CLOCKWISE = [NORTHWEST, NORTH, NORTHEAST, EAST, SOUTHEAST, SOUTH, SOUTHWEST, WEST]

class Grid
  def self.parse(text) = new(text.lines(chomp: true))
  def initialize(rows) = @rows = rows
  attr :rows

  def height = rows.length
  def width = rows.first.length

  def row_range = 0...height
  def col_range = 0...width

  def include?(pos) = pos.row.in?(row_range) && pos.col.in?(col_range)

  def [](pos)
    rows[pos.row][pos.col] if include?(pos)
  end

  def []=(pos, val)
    rows[pos.row][pos.col] = val if include?(pos)
  end

  def each_position(&block)
    enum = Enumerator.new do |y|
      row_range.each { |row| col_range.each { |col| y << Position[row,col] } }
      self
    end
    block ? enum.each(&block) : enum
  end

  def ==(grid) = rows == grid.rows
  def eql?(grid) = rows.eql?(grid.rows)
  def hash = rows.hash

  def dup = self.class.new(rows.map(&:dup))
end

class LinearEquation
  def initialize(terms, constant)
    @terms, @constant = terms, constant
  end

  attr :terms, :constant

  def to_s = [terms_to_s, constant].join ' = '

  def terms_to_s
    s = nil
    terms.each do |term|
      unless s
        s = term.to_s
      else
        if term.coefficient.negative?
          if term.coefficient == -1
            s += " - #{term.variable}"
          else
            s += " - #{-term}"
          end
        else
          s += " + #{term}"
        end
      end
    end
    s
  end

  def term(variable) = terms.find { _1.variable == variable }
  def *(scalar) = self.class.new(terms.map { _1 * scalar }, constant * scalar)

  def reduce!
    factor = terms.first.coefficient
    unless factor == 1
      terms.each { _1.reduce!(factor) }
      @constant *= 1.quo(factor)
    end
  end

  def subtract!(eq)
    eq.terms.each { subtract_term!(_1) }
    @constant -= eq.constant
  end

  def subtract_term!(t2)
    t1 = term(t2.variable)
    if t1
      t1.subtract!(t2)
      terms.delete(t1) if t1.coefficient.zero?
    else
      terms << -t2
    end
  end

  class Term
    def initialize(coefficient, variable)
      @coefficient, @variable = coefficient, variable
    end

    attr :coefficient, :variable

    def to_s
      case coefficient
      when 1
        variable.to_s
      when -1
        "-#{variable}"
      else
        "#{coefficient}#{variable}"
      end
    end

    def reduce!(factor)
      @coefficient = coefficient.quo(factor)
    end

    def subtract!(term)
      @coefficient -= term.coefficient
    end

    def -@ = self.class.new(-coefficient, variable)

    def *(scalar) = self.class.new(coefficient * scalar, variable)
  end

  class System
    def initialize(equations)
      @equations = equations
    end

    attr :equations

    def to_s = equations.map(&:to_s).join("\n")

    def solve!
      # Gaussian elimination
      equations.combination(2).each do |eq1, eq2|
        t1 = eq1.terms.first
        t2 = eq2.term(t1.variable)
        eq1.reduce!
        eq2.subtract!(eq1 * t2.coefficient) if t2
      end
      equations.last.reduce!

      # Back-propagation
      equations.reverse.combination(2).each do |eq2, eq1|
        t2 = eq2.terms.first
        t1 = eq1.term(t2.variable)
        eq1.subtract!(eq2 * t1.coefficient) if t1
      end
    end

    def solution
      equations.to_h { [_1.terms.first.variable, _1.constant] }
    end
  end
end
