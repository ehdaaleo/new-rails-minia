require "test_helper"

class PostTest < ActiveSupport::TestCase
  test "belongs to a creator" do
    assert_equal users(:one), posts(:one).creator
  end

  test "has many editors through post editors" do
    assert_includes posts(:one).editors, editors(:one)
  end
end
