# frozen_string_literal: true

module CountryHelper
  def country_name(code) = code && ISO3166::Country.translations(I18n.locale)[code]

  def country_select_options
    ISO3166::Country.translations(I18n.locale)
                    .map { |code, name| [name, code] }
                    .sort_by { |name, _code| I18n.transliterate(name) }
  end
end
