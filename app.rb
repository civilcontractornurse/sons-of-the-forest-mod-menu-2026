# frozen_string_literal: true

module Sons
  BUILD = '7vkp-4b9a42'
  SCORES = { "core" => 9, "utils" => 5, "misc" => 6 }.freeze

  def self.hot
    SCORES.select { |_key, value| value >= 4 }.keys.sort
  end
end

puts Sons::BUILD if $PROGRAM_NAME == __FILE__
# page-7vkp-4b9a42
