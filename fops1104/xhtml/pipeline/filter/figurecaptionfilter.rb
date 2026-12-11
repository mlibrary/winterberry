module UMPTG::XHTML::Pipeline::Filter

  # Filter to fix figcaptions in FOPS-1104 EPUB.
  class FigureCaptionFilter < UMPTG::XML::Pipeline::Filter

    XPATH = <<-SXPATH
    //*[
    local-name()='figure'
    ]//*[
    local-name()='p'
    and @class='figCaption'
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

      figcaption_node = issue.content.xpath("./ancestor-or-self::*[local-name()='figcaption']").first
      if figcaption_node.nil?
        markup = "<figcaption>" + issue.content.to_xml + "</figcaption>"
        issue.actions << UMPTG::XML::Pipeline::Actions::MarkupAction.new(
                issue,
                options: {
                      action: :replace_node,
                      markup: markup,
                      info_message: \
                          "#{issue.name}, found #{issue.content.name}/@class=\"#{issue.content['class']}\""
                    }
             )
      end
    end
  end
end
