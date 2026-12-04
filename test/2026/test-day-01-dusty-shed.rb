require 'test-helper'
require '2026/day-01-dusty-shed'

class TestDustyShed < Minitest::Test
  def setup
    @input = <<END
57
57
55
57
76
78
57
45
43
78
43
76
43
78
57
45
57
76
43
43
76
END
    @subject = DustyShed.parse(@input)
  end

  def test_product_of_top_three
    assert_equal 186276, @subject.product_of_top_three
  end

  def test_product_of_bottom_three
    assert_equal 193050, @subject.product_of_bottom_three
  end
end
