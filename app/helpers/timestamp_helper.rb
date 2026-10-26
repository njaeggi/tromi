# frozen_string_literal: true

module TimestampHelper
  def timestamps(record)
    t("global.timestamps", created_at: l(record.created_at, format: :long),
                           updated_at: l(record.updated_at, format: :long))
  end
end
