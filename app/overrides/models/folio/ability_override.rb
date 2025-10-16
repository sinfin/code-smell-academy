# frozen_string_literal: true

# If You add custom rules here, make sure to also add them to `object.currently_available_actions` method!
Folio::Ability.class_eval do
  def ability_rules
    folio_rules
    sidekiq_rules
    code_smell_academy_rules
  end

  def code_smell_academy_rules
    code_smell_academy_blog_rules
    code_smell_academy_test_rules if Rails.env.test?
  end

  def code_smell_academy_blog_rules
    return unless defined?(CodeSmellAcademy::Blog)

    if user.superadmin? || user.has_any_roles?(site:, roles: [:administrator, :manager])
      can :do_anything, CodeSmellAcademy::Blog::Article, { site: }
      can :do_anything, CodeSmellAcademy::Blog::Author, { site: }
      can :do_anything, CodeSmellAcademy::Blog::Topic, { site: }
    end
  end

  def code_smell_academy_test_rules
    # for ability scopes testing
    if user.has_any_roles?(site:, roles: [:manager])
      cannot :read, Folio::Lead, { site:, email: "manager_cant@see.me" }
      cannot :update, Folio::Lead, { site:, email: "manager_can_read_but_not_update@see.me" }
    end
  end
end
