require_relative '../util'

class RhythmicFactory
  def self.parse(text)
    buttons = text.split(' ').map { Button.parse(_1) }
    new(buttons)
  end

  class Button
    def self.parse(text)
      text = text[1..-2]
      case text
      when /\A(\d+)\z/
        NumberButton.new($1.to_i)
      when /\*(\d+)/
        MultiplyButton.new($1.to_i)
      when /\/(\d+)/
        DivideButton.new($1.to_i)
      when /(\d+)->(\d+)/
        ReplaceButton.new($1, $2)
      when /oct/
        OctalButton.new
      when /bksp/
        BackspaceButton.new
      end
    end
  end

  class NumberButton < Button
    attr :number

    def initialize(number)
      @number = number
    end

    def press(display)
      if display == 0
        number
      else
        (display.to_s + number.to_s).to_i
      end
    end
  end

  class MultiplyButton < Button
    attr :number

    def initialize(number)
      @number = number
    end

    def press(display)
      display * number
    end
  end

  class DivideButton < Button
    attr :number

    def initialize(number)
      @number = number
    end

    def press(display)
      display / number
    end
  end

  class ReplaceButton < Button
    attr :number1, :number2

    def initialize(number1, number2)
      @number1, @number2 = number1, number2
    end

    def press(display)
      display.to_s.gsub(number1, number2).to_i
    end
  end

  class OctalButton < Button
    def press(display)
      display.to_s(8).to_i
    end
  end

  class BackspaceButton < Button
    def press(display)
      display / 10
    end
  end

  attr :buttons

  def initialize(buttons)
    @buttons = buttons
  end

  def reachable_in(num_presses)
    if num_presses == 0
      Set.new([0])
    else
      set = reachable_in(num_presses - 1)
      set + set.flat_map do |display|
        buttons.map do |button|
          new_display = button.press(display)
          if new_display > 9999
            display
          else
            new_display
          end
        end
      end
    end
  end

  def sum_of_reachable_in_three
    reachable_in(3).sum
  end

  def sum_of_reachable
    reachable_in(20).sum
  end
end

if defined? DATA
  input = DATA.read
  obj = RhythmicFactory.parse(input)
  puts obj.sum_of_reachable_in_three
  puts obj.sum_of_reachable
end

__END__
[bksp] [0->3] [*6] [7] [oct] [*8] [1] [1->9] [/2]
