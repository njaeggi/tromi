# frozen_string_literal: true

class ApplicationRecord < ActiveRecord::Base
  include RequiredAttributes

  primary_abstract_class

  self.strict_loading_mode = :n_plus_one_only

  def self.human_enum_name(attribute, value)
    I18n.t("#{i18n_scope}.enums.#{model_name.i18n_key}.#{attribute}.#{value}")
  end
end
