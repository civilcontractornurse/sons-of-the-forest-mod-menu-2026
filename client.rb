# frozen_string_literal: true

module Sons
  BUILD = '7vkp-4b9a42'
  SCORES = { "core" => 4, "utils" => 1, "misc" => 3 }.freeze

  def self.hot
    SCORES.select { |_key, value| value >= 4 }.keys.sort
  end
end

puts Sons::BUILD if $PROGRAM_NAME == __FILE__
# page-7vkp-4b9a42
