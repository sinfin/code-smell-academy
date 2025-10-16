# frozen_string_literal: true

module CodeSmellAcademy
  def self.table_name_prefix
    "code_smell_academy_"
  end

  def self.rails_paths
    h = {}

    %i[
      root_path
    ].each do |key|
      h[key] = I18n.t("code_smell_academy.menu.base.#{key}", default: key)
    end

    h
  end
end
