module UMPTG::XHTML::Pipeline::Filter

  class ObjectImageFilter < UMPTG::XML::Pipeline::Filter

    XPATH = <<-SXPATH
    //*[
    local-name()='object'
    ]//*[
    local-name()='img'
    ]
    SXPATH

    def initialize(process, options: {})
      super(
              process,
              :xhtml_object_image,
              XPATH,
              options: options
            )
    end

    def review(issue, options: {})
      super(
              issue,
              options: options
           )

      object_node = issue.content.xpath("./ancestor::*[local-name()='object']").first
      issue.actions << UMPTG::XML::Pipeline::Actions::MarkupAction.new(
               issue,
               options: {
                    reference_node: object_node,
                    action: :replace_node,
                    markup: issue.content.to_xml,
                   info_message: \
                     "#{issue.name}, #{issue.content.name} found object #{object_node.content}"
                   }
           )
    end
  end
end
