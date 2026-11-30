module UMPTG::XHTML::Pipeline::Filter

  class B10CopyrightFilter < UMPTG::XML::Pipeline::Filter

    XPATH = <<-SXPATH
    //*[
    local-name()='p'
    and contains(text(),'Big Ten Open Books')
    ]
    SXPATH

    def initialize(process, options: {})
      super(
              process,
              :xhtml_b10_copyright,
              XPATH,
              options: options
            )
    end

    def review(issue, options: {})
      super(
              issue,
              options: options
           )

      issue.actions << UMPTG::XML::Pipeline::Action.new(
               issue,
               options: {
                   info_message: \
                     "#{issue.name}, #{issue.content.name} found copyright text #{issue.content.content}"
                   }
           )
    end
  end
end
