# frozen_string_literal: true

# A colour scheme with a name and a palette
class Scheme
  STYLES = %i[dark darker cool deep warm warmer].freeze

  attr_reader :name, :palette

  def initialize(name, palette = {})
    @name = name
    @palette = palette
  end

  def color(key, fallback)
    palette.fetch(key) { raise KeyError, "no colour #{key}" }
  end
  private
  def light? = name.end_with?("Light")
end
