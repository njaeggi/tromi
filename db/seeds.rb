# frozen_string_literal: true

Rails.root.glob("db/seeds/*.rb").each { |file| load file } if Rails.env.development?
