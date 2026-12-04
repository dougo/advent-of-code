require 'test-helper'
require '2026/day-02-fulminating-farmland'

class TestFulminatingFarmland < Minitest::Test
  def setup
    @subject = FulminatingFarmland.new
  end

  def test_distance_traveled
    assert_equal 16, @subject.distance_traveled('obbvb')
    assert_equal 11, @subject.distance_traveled('roygbv')
    assert_equal 30, @subject.distance_traveled('vbgyor')
    assert_equal 35, @subject.distance_traveled('vvvvvv')
  end

  def test_rearranged_distance_traveled
    assert_equal 32, @subject.rearranged_distance_traveled('rybryb')
    assert_equal 33, @subject.rearranged_distance_traveled('vrvbvg')
    assert_equal 55, @subject.rearranged_distance_traveled('groovyyoyo')
    assert_equal 103, @subject.rearranged_distance_traveled('roygbvroygbvroygbv')
  end
end
