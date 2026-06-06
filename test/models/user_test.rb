require "test_helper"

class UserTest < ActiveSupport::TestCase
  test "is invalid without required fields" do
    user = User.new

    assert_not user.valid?
    assert_includes user.errors[:name], "can't be blank"
    assert_includes user.errors[:dob], "can't be blank"
    assert_includes user.errors[:email], "can't be blank"
    assert_includes user.errors[:phone_number], "can't be blank"
    assert_includes user.errors[:address], "can't be blank"
  end

  test "is invalid with malformed email" do
    user = User.new(
      name: "Ehdaa",
      dob: Date.new(2000, 1, 1),
      email: "not-an-email",
      phone_number: "123456789",
      address: "Minia"
    )

    assert_not user.valid?
    assert_includes user.errors[:email], "is invalid"
  end

  test "requires unique email" do
    user = User.new(
      name: "Ehdaa",
      dob: Date.new(2000, 1, 1),
      email: users(:one).email,
      phone_number: "123456789",
      address: "Minia"
    )

    assert_not user.valid?
    assert_includes user.errors[:email], "has already been taken"
  end
end
