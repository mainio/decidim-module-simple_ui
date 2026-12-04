# frozen_string_literal: true

module Decidim
  module SimpleUi
    module LikersListCellExtensions
      extend ActiveSupport::Concern

      included do
        def full_likers
          @full_likers ||= base_relation
                           .map { |identity| present(identity.author) }
                           .grep_v(Decidim::NilPresenter)
        end

        def display_link(text, css_class: "")
          link_to(text, "#",
                  class: "text-sm font-semibold text-primary inline-block #{css_class}",
                  data: { "dialog-open": "likesModal-#{model.id}" })
        end
      end
    end
  end
end
