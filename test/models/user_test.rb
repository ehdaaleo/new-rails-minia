require "test_helper"

class UserTest < ActiveSupport::TestCase
  test "has many posts as creator" do
    assert_includes users(:one).posts, posts(:one)
  end
end
