require 'test-helper'
require '2026/day-09-peaceful-parlor'

class TestPeacefulParlor < Minitest::Test
  def setup
    @input = <<END
...#..
......
F...F.
L..7..
......
...#..
END
    @expected = <<END
F-7#F7
L.....
F..JF.
L..7..
F.....
L-J#LJ
END
    @tiny_input = <<END
F-7
|#|
L-J
END
    @larger_input = <<END
..........
.|.F..|...
..|....-..
...L.F-..J
L...#...-.
.....-...|
..7#L..|..
|.........
..||..-.-.
..........
END
    @expected_larger = <<END
F7F-.....7
|||F..|L..
..||FJL-..
...LJF-..J
L..7#L..-7
F..JF-.F7|
|F7#L..|||
|||F...JLJ
||||..---7
LJLJL----J
END
    @subject = PeacefulParlor.parse(@input)
    @tiny_subject = PeacefulParlor.parse(@tiny_input)
    @larger_subject = PeacefulParlor.parse(@larger_input)
  end

  def test_deduce_damaged_traces!
    @subject.deduce_damaged_traces!
    assert_equal Grid.parse(@expected), @subject.grid

    @larger_subject.deduce_damaged_traces!
    assert_equal Grid.parse(@expected_larger), @larger_subject.grid
  end

  def test_total_print_time
    assert_equal 290521, @subject.total_print_time
    assert_equal 50104, @tiny_subject.total_print_time
    assert_equal 1853455, @larger_subject.total_print_time
  end
end
