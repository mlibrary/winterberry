module UMPTG::XHTML::Pipeline::Filter

  # Filter to fix figcaptions in FOPS-1198 EPUB.
  class FigureCaptionFilter < UMPTG::XML::Pipeline::Filter

    XPATH = <<-SXPATH
    //*[
    local-name()='figcaption'
    ]/*[
    local-name()='a'
    ] | //*[
    local-name()='table'
    ]/*[
    local-name()='caption'
    ]/*[
    local-name()='b'
    ]/*[
    local-name()='a'
    ]
    SXPATH

    def initialize(process, options: {})
      super(
              process,
              :xhtml_figure_caption,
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
      puts "entry=#{File.basename(entry.name)},previous=#{issue.content.previous_sibling.nil?},content=#{issue.content.inner_html}"

      unless issue.content.inner_html.strip.empty? or !issue.content.previous_sibling.nil?
        puts "creating action"
        issue.actions << UMPTG::XML::Pipeline::Actions::MarkupAction.new(
                issue,
                options: {
                      action: :replace_node,
                      markup: issue.content.inner_html,
                      info_message: \
                          "#{issue.name}, found caption link #{issue.content.text}"
                    }
             )
      end
    end
  end
end
