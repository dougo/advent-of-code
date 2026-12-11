require 'test-helper'
require '2026/day-06-obscured-airfield'

class TestObscuredAirfield < Minitest::Test
  def setup
    @input = <<END
7-8
6-9,8
1-4,6
5-7,6,2
9-2,4
3-1
8-3
END
    @subject = ObscuredAirfield.parse(@input)
  end

  def test_middle_of_grid
    assert_equal 6, @subject.middle_of_grid
  end

  def test_position_of
    skip
    @subject.place_light_at!(1, Position[11,20])
    @subject.place_light_at!(2, Position[10,22])
    @subject.place_light_at!(3, Position[12,20])
    assert_equal Position[12,22], @subject.position_of(7)
  end
end
