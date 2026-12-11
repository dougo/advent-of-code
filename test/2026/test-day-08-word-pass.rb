require 'test-helper'
require '2026/day-08-word-pass'

class TestWordPass < Minitest::Test
  def setup
    @input = <<END
Seed: abcde
Password start: 60
Password length: 8
END
    @subject = WordPass.parse(@input)
  end

  def test_password
    assert_equal 'dceacbed', @subject.password
  end
end
