require "test_helper"

class EditorTest < ActiveSupport::TestCase
  test "has many posts through post editors" do
    assert_includes editors(:one).posts, posts(:one)
  end
end
