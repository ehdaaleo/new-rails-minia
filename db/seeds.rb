users = [
  { name: "Ehdaa", email: "ehdaa@example.com" },
  { name: "Mona", email: "mona@example.com" }
].map do |attributes|
  User.find_or_create_by!(email: attributes[:email]) do |user|
    user.name = attributes[:name]
  end
end

editors = [
  { name: "Ali", email: "ali.editor@example.com" },
  { name: "Sara", email: "sara.editor@example.com" }
].map do |attributes|
  Editor.find_or_create_by!(email: attributes[:email]) do |editor|
    editor.name = attributes[:name]
  end
end

post = Post.find_or_create_by!(title: "Lab Four MVC") do |new_post|
  new_post.content = "A seeded post that belongs to a creator and can have many editors."
  new_post.creator = users.first
end

editors.each do |editor|
  PostEditor.find_or_create_by!(post: post, editor: editor)
end
