# EasyBool

Tiny boolean casting utility for Ruby.

Is this a world-changing gem?  
Absolutely not.

Could you write this yourself in 30 seconds?  
Also yes.

But sometimes fun little projects are the best way to learn how gems work, and typing:

```ruby
ActiveModel::Type::Boolean.new.cast(value)
```

every single time felt unnecessarily dramatic.

So here we are.

---

## Installation

Add this line to your application's Gemfile:

```ruby
gem "easy_bool"
```

And then execute:

```bash
bundle install
```

Or install directly:

```bash
gem install easy_bool
```

---

## Usage

```ruby
require "easy_bool"

EasyBool.cast("true")
# => true

EasyBool.cast("false")
# => false

EasyBool.cast("1")
# => true

EasyBool.cast("0")
# => false

EasyBool.cast(nil)
# => false
```

---

## Supported Truthy Values

```ruby
true
1
"1"
"true"
"t"
"yes"
"y"
"on"
```

Whitespace and casing are ignored:

```ruby
EasyBool.cast(" TRUE ")
# => true
```

---

## Supported Falsey Values

```ruby
false
0
"0"
"false"
"f"
"no"
"n"
"off"
nil
```

---

## Defaults

Unknown values fall back to the provided default.

```ruby
EasyBool.cast("maybe")
# => false

EasyBool.cast("maybe", default: true)
# => true
```

---

## Convenience Methods

```ruby
EasyBool.true?("yes")
# => true

EasyBool.false?("off")
# => true
```

---

## Rails Example

```ruby
hidden = EasyBool.cast(params[:hidden])

if hidden
  # do something
end
```

---

## Why Does This Exist?

Mostly because:
- building tiny tools is fun
- learning how gems work is useful
- overengineering small problems is a developer tradition

And honestly:

```ruby
EasyBool.cast(value)
```

just feels nicer.

---

## Development

Run tests:

```bash
bundle exec rspec
```

Interactive console:

```bash
bin/console
```

Build gem:

```bash
bundle exec rake build
```

Install locally:

```bash
gem install pkg/easy_bool-x.x.x.gem
```

---

## Contributing

If you somehow discover a groundbreaking boolean edge case, PRs are welcome.

---

## License

MIT