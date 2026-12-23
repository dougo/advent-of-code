require 'test-helper'
require '2026/day-10-icy-expanse'

class TestIcyExpanse < Minitest::Test
  def setup
    @input = <<END
###################
#@#...#@....#@....#
#.#.#.#.###.#.#####
#...#.#.#.#.#.#...#
#.#####.#.#.#.#.#.#
#....S#...#S#...#S#
###################

#########################
#@..#.#@....#@..#.#@....#
#.###.#.#####.#.#.#####.#
#.....#.#...#.#.#.#.#...#
#####.#.#.###.###.#.#.###
#....S#....S#....S#....S#
#########################

#########################
#@..#...#@....#.#@......#
#.#.#.#.#.#####.#.#.#####
#.#...#.#.#.....#.#.....#
#.#######.#.###.#.#####.#
#...#...#.#...#.#.#...#.#
#.#.#.###.###.#.#.###.#.#
#.#....S#.....#S#...#..S#
#########################
END
    @subject = IcyExpanse.parse(@input)
  end

  def test_product_of_min_instructions
    assert_equal 48384, @subject.product_of_min_instructions
  end

  def test_min_instructions_broadcast
    assert_equal 21, @subject.regions[0].min_instructions(broadcast: true)
  end

  def test_product_of_min_instructions_broadcast
    assert_equal 21 * 16 * 34, @subject.product_of_min_instructions(broadcast: true)
  end
end
