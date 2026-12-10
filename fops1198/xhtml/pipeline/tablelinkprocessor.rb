module UMPTG::EPUB

  class TableLinkProcessor < UMPTG::EPUB::Pipeline::Processor
    def initialize(name, filters: nil, options: {}, logger: nil)
      m_filters = filters.nil? ? UMPTG::XHTML::Pipeline.FFILTERS : \
                  filters.merge(UMPTG::XHTML::Pipeline.FFILTERS)

      options = {
              xhtml_table_link: true,
              xhtml_figure_id: true
            } if options.keys.empty?

      super(
              name,
              filters: m_filters,
              options: options,
              logger: logger
            )
    end

    def review(entry_actions, options: {}, logger: nil)
      super(
              entry_actions,
              options: options,
              logger: logger
            )
=begin
      epub = entry_actions.first.entry.files.epub
      opf_ea = entry_actions.select {|ea| ea.entry.name == epub.rendition.entry.name }.first

      entry_actions.each do |ea|
        if ea.issues.count > 0
          manifest_item = epub.rendition.manifest.find(entry_name: ea.entry.name).first
          unless manifest_item.nil?
            issue = UMPTG::Issue.new(
                    name: :xhtml_object_image,
                    content: manifest_item
                  )
            opf_ea.issues << issue

            issue.actions << UMPTG::XML::Pipeline::Actions::RemoveAttributeAction.new(
                     issue,
                     options: {
                          attribute_name: "properties",
                         info_message: \
                           "#{issue.name}, #{issue.content.name} found attribute properties=\"#{issue.content['properties']}\""
                         }
                 )
          end
        end
      end
=end
    end
  end
end
