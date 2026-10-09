# frozen_string_literal: true

class ApplicationRecord < ActiveRecord::Base
  primary_abstract_class

  self.strict_loading_mode = :n_plus_one_only
end
