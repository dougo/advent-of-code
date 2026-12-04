require 'test-helper'
require '2026/day-03-foggy-forest'

class TestFoggyForest < Minitest::Test
  def setup
    @input = <<END
#...#
.....
.....
.....
#...#

.#..#
.....
.....
.#..#
.....

.....
.....
.##..
.##..
.....

#.###
.##.#
##.##
.#.#.
.##.#

#..#
.##.
.##.
#..#

#...#
.....
..#.#
.....
#.#.#

#...#..
.......
..#...#
.......
#...#..
.......
..#...#

.##..
.##.#
.....
#.##.
..##.

#.#.#
.....
#.#.#
.....
#.#.#

#####
#####
#####
#####
#####

.#...
....#
.....
#....
...#.

..#..
.....
#...#
.....
..#..

....#..
.......
#......
.......
......#
.......
..#....

#..#..#
.......
.......
#..#..#
.......
.......
#..#..#

..#....
....#..
.#....#
...#...
#....#.
..#....
....#..

#######
#######
#######
#######
#######
#######
#######
END
    @inputs = @input.split <<END


END
    @subjects = @inputs.map { FoggyForest.parse(_1) }
  end

  def test_num_squares
    assert_equal 1, @subjects[0].num_squares
    assert_equal 1, @subjects[1].num_squares
    assert_equal 1, @subjects[2].num_squares
    assert_equal 1, @subjects[3].num_squares

    assert_equal 2, @subjects[4].num_squares
    assert_equal 2, @subjects[5].num_squares
    assert_equal 2, @subjects[6].num_squares
    assert_equal 2, @subjects[7].num_squares

    assert_equal 5, @subjects[8].num_squares

    assert_equal 30, @subjects[9].num_squares
  end

  def test_num_squares_including_rotations
    assert_equal 1, @subjects[0].num_squares_including_rotations
    assert_equal 1, @subjects[10].num_squares_including_rotations
    assert_equal 1, @subjects[11].num_squares_including_rotations
    assert_equal 1, @subjects[12].num_squares_including_rotations

    assert_equal 6, @subjects[13].num_squares_including_rotations
    assert_equal 6, @subjects[14].num_squares_including_rotations

    assert_equal 5, @subjects[3].num_squares_including_rotations

    assert_equal 196, @subjects[15].num_squares_including_rotations
  end
end
