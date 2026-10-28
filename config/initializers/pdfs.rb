# frozen_string_literal: true

require "prawn/measurement_extensions"

module Pdfs
end

Rails.autoloaders.main.push_dir(
  Rails.root.join("app/pdfs"), namespace: Pdfs
)

Prawn::Fonts::AFM.hide_m17n_warning = true
