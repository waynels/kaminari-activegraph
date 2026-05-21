# Kaminari::ActiveGraph

Adds [ActiveGraph](https://github.com/neo4jrb/activegraph) (Neo4j.rb) **11+**
support to [kaminari](https://github.com/kaminari/kaminari).

This gem is a port of
[kaminari-neo4j](https://github.com/megorei/kaminari-neo4j) updated for the
modern `activegraph` gem (the `neo4j` gem was renamed to `activegraph` starting
with 10.x, and the top-level constant moved from `Neo4j` to `ActiveGraph`).

## Installation

Add this line to your application's Gemfile:

```ruby
gem 'kaminari-activegraph'
```

And then execute:

```sh
$ bundle
```

Or install it yourself as:

```sh
$ gem install kaminari-activegraph
```

## Usage

Once required, every `ActiveGraph::Node` model and `QueryProxy` chain gains the
standard kaminari `#page` / `#per` methods:

```ruby
class User
  include ActiveGraph::Node
  property :name
end

User.page(2).per(20)
User.where(active: true).page(1).per(50)
```

The returned object is a `Kaminari::ActiveGraph::Paginated` collection that
exposes `current_page`, `total_count`, `total_pages`, `limit_value`,
`offset_value`, `entry_name`, etc., and is compatible with kaminari view
helpers such as `paginate @users`.

## Compatibility

| Dependency    | Version    |
| ------------- | ---------- |
| activegraph   | `>= 11.0`  |
| kaminari      | `>= 1.2.1` |
| activesupport | `>= 6.0`   |
| ruby          | `>= 2.7`   |

For older `neo4j` (≤ 9.x) projects use the original
[kaminari-neo4j](https://github.com/megorei/kaminari-neo4j) gem instead.

## Contributing

1. Fork it
2. Create your feature branch (`git checkout -b my-new-feature`)
3. Run the test suite (`bundle exec rspec`)
4. Commit your changes (`git commit -am 'Add some feature'`)
5. Push to the branch (`git push origin my-new-feature`)
6. Create a new Pull Request

## License

The gem is available as open source under the terms of the
[MIT License](LICENSE.txt).
