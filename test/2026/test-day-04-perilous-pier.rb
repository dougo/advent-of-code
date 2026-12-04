require 'test-helper'
require '2026/day-04-perilous-pier'

class TestPerilousPier < Minitest::Test
  def setup
    @input = <<END
rgbrgbrgbr
?rv
o??v???y
??bg?v??
??b?????
???
END
    @subject = PerilousPier.parse(@input)
    @input2 = <<END
rro??
?g
?g???
??r?????
??g?
??
yy?v?o
???v
b?g??
?y??v?or
????r?o
??
?????
?r??v?r
END
    @subject2 = PerilousPier.parse(@input2)
  end

  def test_num_required_instructions_for_barcode
    assert_equal 'rgb',   @subject.shortest_instructions_for_barcode(@subject.barcodes[0])
    assert_equal 'vr',    @subject.shortest_instructions_for_barcode(@subject.barcodes[1])
    assert_equal 'o?yv?', @subject.shortest_instructions_for_barcode(@subject.barcodes[2])
    assert_equal '?vbg',  @subject.shortest_instructions_for_barcode(@subject.barcodes[3])
    assert_equal 'b',     @subject.shortest_instructions_for_barcode(@subject.barcodes[4])
    assert_equal '?',     @subject.shortest_instructions_for_barcode(@subject.barcodes[5])
  end

  def test_num_required_instructions
    assert_equal 16, @subject.num_required_instructions
  end

  def test_num_required_instructions_without_newlines
    assert_equal 16, @subject2.num_required_instructions_without_newlines
  end
end
