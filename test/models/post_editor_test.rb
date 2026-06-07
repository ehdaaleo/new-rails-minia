require "test_helper"

class PostEditorTest < ActiveSupport::TestCase
  test "connects a post to an editor" do
    post_editor = post_editors(:one)

    assert_equal posts(:one), post_editor.post
    assert_equal editors(:one), post_editor.editor
  end
end
