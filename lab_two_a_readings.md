# Lab Two A Reading Summaries

## Active Record vs Repository Pattern
- Active Record combines business logic and persistence in the same model class.
- It makes Rails apps simple and idiomatic by letting models directly manage database interactions.
- Repository Pattern separates persistence from domain logic, providing an explicit interface for data access.
- That pattern can improve testability and flexibility but adds extra abstraction in Rails apps.

## Ruby on Rails Migrations
- Migrations are versioned Ruby classes that define database schema changes.
- They allow teams to evolve the schema incrementally and roll changes back when needed.
- Use `rails db:migrate`, `rails db:rollback`, and `rails db:schema:load` to manage schema state.
- Migrations keep database structure in source control alongside application code.

## Ruby Object Model
- Everything in Ruby is an object, including classes and modules.
- Classes are instances of `Class`, and inheritance is implemented through method lookup in the ancestor chain.
- Ruby supports open classes, so behavior can be extended at runtime.
- `self`, eigenclasses, and `method_missing` are all part of Ruby's dynamic object model.

## Ruby Modules
- Modules provide namespaces and mixins, helping avoid class inheritance complexity.
- `include` mixes instance methods into a class, while `extend` mixes class methods.
- Modules can define shared behavior and constants without creating a concrete class.
- They are the idiomatic way to share code across multiple classes in Ruby.
