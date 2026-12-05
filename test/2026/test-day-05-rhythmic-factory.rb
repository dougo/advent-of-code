require 'test-helper'
require '2026/day-05-rhythmic-factory'

class TestRhythmicFactory < Minitest::Test
  def setup
    @input = <<END
[9] [*9] [/2] [1->9] [oct] [bksp]
END
    @subject = RhythmicFactory.parse(@input)
  end

  def test_sum_of_reachable_in_three
    assert_equal 4268, @subject.sum_of_reachable_in_three
  end

  def test_sum_of_reachable
    assert_equal 35332647, @subject.sum_of_reachable
  end
end
