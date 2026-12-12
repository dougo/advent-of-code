require 'test-helper'
require '2026/day-12-unfathomable-workshop'

class TestUnfathomableWorkshop < Minitest::Test
  def setup
    @input = <<END
Room "T":

92tt9
2929t
TTt2T
ttt29
99t9t

##.##
##..#
..#..
#...#
##.##


Room "t":

t9tt9
9t2tt
t9t9t
tt22t
9tt29

##.##
##..#
..#..
#..##
##.##


Room "9":

92229
ttt9t
t2ttt
t9t29
9tt9t

##.##
###.#
..#..
#.###
##.##


Room "2":

92299
222t2
222t2
9t222
29229

##.##
#..##
..#..
##..#
##.##
END
    @expected_mundane = <<END
##.####.####.####.####.##
###.##..####..###..####.#
..#....#....#....#....#..
#.#####..##..###..###.###
##.####.####.####.####.##
##.####.####.####.####.##
#..#####.##..#####.###..#
..#....#....#....#....#..
##..##.#####..##.####..##
##.####.####.####.####.##
##.####.####.####.####.##
##..###..###..##..####..#
..#....#....#....#....#..
#...##...##..####..##...#
##.####.####.####.####.##
##.####.####.####.####.##
##..###..###..##..#####.#
..#....#....#....#....#..
#..###..###..####..##.###
##.####.####.####.####.##
##.####.####.####.####.##
###.####.###..####.###..#
..#....#....#....#....#..
#.####.####..###.####..##
##.####.####.####.####.##
END
    @subject = UnfathomableWorkshop.parse(@input)
  end

  def test_deploy_mundane_mode
    assert_equal @expected_mundane.lines(chomp: true), @subject.deploy_mundane_mode.rows
  end

  def test_fewest_steps_to_cross
    assert_equal 40, @subject.fewest_steps_to_cross(0)
    assert_equal 19472200, @subject.fewest_steps_to_cross(8)
  end
end
