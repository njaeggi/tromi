# frozen_string_literal: true

class SettingsController < ApplicationController
  def edit
    render Views::Settings::Edit.new(setting:)
  end

  def update
    if setting.update(setting_params)
      redirect_to edit_settings_path, notice: t(".success")
    else
      render Views::Settings::Edit.new(setting:), status: :unprocessable_content
    end
  end

  private

  def setting_params
    params.expect(setting: [
                    :label_name, :label_code, :product_sku_pattern, :brand_logo
                  ])
  end

  def setting = @setting ||= Setting.instance
end
