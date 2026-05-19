# frozen_string_literal: true

require_relative "easy_bool/version"

module EasyBool
  class Error < StandardError; end
  # Your code goes here...

  TRUE_VALUES = [true, 1, "1", "true", "t", "yes", "y", "on"].freeze
  FALSE_VALUES = [false, 0, "0", "false", "f", "no", "n", "off"].freeze

  def self.cast(value, default: false)
    return default if value.nil?

    normalized_value = value.is_a?(String) ? value.strip.downcase : value

    return true if TRUE_VALUES.include?(normalized_value)
    return false if FALSE_VALUES.include?(normalized_value)

    default
  end

  def self.true?(value)
    cast(value)
  end

  def self.false?(value)
    !cast(value)
  end
end
