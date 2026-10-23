# frozen_string_literal: true

# Detects attributes that cannot be left blank, similar to simple_form gem:
# https://github.com/heartcombo/simple_form/blob/main/lib/simple_form/helpers/required.rb
# https://github.com/heartcombo/simple_form/blob/main/lib/simple_form/helpers/validators.rb
module RequiredAttributes
  extend ActiveSupport::Concern

  def required_attribute?(attribute)
    required_by_validators?(attribute) || required_by_association?(attribute)
  end

  private

  def required_by_validators?(attribute)
    self.class.validators_on(attribute).any? { |validator| rejects_blank?(validator) }
  end

  def required_by_association?(attribute)
    reflection = self.class.reflect_on_all_associations(:belongs_to).find { it.foreign_key.to_s == attribute.to_s }
    reflection.present? && self.class.belongs_to_required_by_default && !reflection.options[:optional]
  end

  def rejects_blank?(validator)
    case validator.kind
    when :presence then true
    when :numericality then validator.options.values_at(:allow_nil, :allow_blank).none?
    else false
    end
  end
end
