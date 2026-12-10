module UMPTG::XHTML::Pipeline::Filter

  class FigureIdFilter < UMPTG::XML::Pipeline::Filter

    XPATH = <<-SXPATH
    //*[
    local-name()='figure'
    ]
    SXPATH

    def initialize(process, options: {})
      super(
              process,
              :xhtml_figure_id,
              XPATH,
              options: options
            )
    end

    def review(issue, options: {})
      super(
              issue,
              options: options
           )
      entry = options[:entry]

      issue.actions << UMPTG::XML::Pipeline::Action.new(
              issue,
              options: {
                    info_message: \
                        "#{issue.name}, found figure=#{File.basename(entry.name)}\##{issue.content['id']}"
                  }
           )
    end
  end
end
