# frozen_string_literal: true

module CodeSmellAcademy::UiHelper
  def code_smell_academy_ui_button(**kwargs)
    render(CodeSmellAcademy::Ui::ButtonComponent.new(**kwargs))
  end

  def code_smell_academy_ui_buttons(**kwargs)
    render(CodeSmellAcademy::Ui::ButtonsComponent.new(**kwargs))
  end

  def code_smell_academy_ui_icon(name, **kwargs)
    render(CodeSmellAcademy::Ui::IconComponent.new(name:, **kwargs))
  end

  def code_smell_academy_ui_image(placement, size, **kwargs)
    render(CodeSmellAcademy::Ui::ImageComponent.new(placement:, size:, **kwargs))
  end

  def code_smell_academy_ui_tabs(**kwargs)
    render(CodeSmellAcademy::Ui::TabsComponent.new(**kwargs))
  end
end
