# frozen_string_literal: true

class ModelTranslationCheck
  IGNORED_ATTRIBUTES = ["id", "password_digest"].freeze
  MODEL_PLURAL_KEYS = ["one", "other"].freeze

  def missing_keys
    I18n.available_locales.flat_map { |locale| models.flat_map { missing_keys_for(it, locale) } }.uniq
  end

  private

  def models
    Rails.application.eager_load!
    ApplicationRecord.descendants.reject(&:abstract_class?).sort_by(&:name)
  end

  def missing_keys_for(model, locale)
    (missing_model_keys(model, locale) + missing_attribute_keys(model, locale)).map { "#{locale}.#{it}" }
  end

  def missing_model_keys(model, locale)
    MODEL_PLURAL_KEYS.map { "activerecord.models.#{model.model_name.i18n_key}.#{it}" }
                     .reject { I18n.exists?(it, locale) }
  end

  def missing_attribute_keys(model, locale)
    attribute_names(model).filter_map do |attribute|
      keys = model.lookup_ancestors.map { "activerecord.attributes.#{it.model_name.i18n_key}.#{attribute}" }
      keys.last if keys.none? { I18n.exists?(it, locale) }
    end
  end

  def attribute_names(model)
    model.column_names + model.reflect_on_all_associations.map { it.name.to_s } - IGNORED_ATTRIBUTES
  end
end
