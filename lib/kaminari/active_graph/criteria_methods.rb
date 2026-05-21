module Kaminari
  module ActiveGraph
    module CriteriaMethods
      include Kaminari::PageScopeMethods

      delegate :model, to: :source
      delegate :default_per_page, :max_per_page, :max_pages, to: :model

      def entry_name(options = {})
        if model.model_name.respond_to?(:human)
          model.model_name.human(options.merge(default: model.name)).downcase
        else
          model.name.downcase
        end
      end

      def limit_value
        per_page
      end

      def offset_value
        (current_page - 1) * per_page
      end

      def total_count
        total
      end
    end
  end
end
