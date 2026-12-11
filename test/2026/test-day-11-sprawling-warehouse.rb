require 'test-helper'
require '2026/day-11-sprawling-warehouse'

class TestSprawlingWarehouse < Minitest::Test
  def setup
    @input = <<END
acc = acc + 48 if acc < 460
acc = 1538 - acc
acc = 2109 - acc if acc > 1055
acc = acc + 513
acc = acc + -8 if acc > 1554
acc = 3937 - acc
acc = 4773 - acc if acc > 2385
acc = acc + 1 if acc > 2380
acc = 4765 - acc if acc < 2382
acc = acc + -1 if acc < 2384
acc = 4769 - acc if acc < 2385
acc = acc + -359
END
    @subject = SprawlingWarehouse.parse(@input)
  end

  # TODO: test negative number in condition

  def test_calculate_location
    assert_equal 3545, @subject.calculate_location(2026)
  end

  def test_num_locations_which_produce
    assert_equal 40, @subject.num_locations_which_produce(2026)
  end
end
