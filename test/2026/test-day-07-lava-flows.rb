require 'test-helper'
require '2026/day-07-lava-flows'

class TestLavaFlows < Minitest::Test
  def setup
    @input = <<END
A is at 10606,13707
B is +17,-161 from A
C is -91,+60 from D
E is at 10379,13888
G is +0,-0 from H
SHOVEL is between F and C
F is at 9960,13817
D is between E and B
END
    @subject = LavaFlows.parse(@input)
  end

  def test_shovel_coordinates
    assert_equal Position[10185,13797], @subject.shovel_coordinates
  end
end
