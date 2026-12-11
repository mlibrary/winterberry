module UMPTG::XHTML::Pipeline::Filter

  # Filter to fix notes in FOPS-1198 V2 EPUB.
  class NoteFixFilter < UMPTG::XML::Pipeline::Filter

    XPATH = <<-SXPATH
    //*[
    local-name()='p'
    and starts-with(@class,'Notein')
    ]
    SXPATH

    def initialize(process, options: {})
      super(
              process,
              :xhtml_note_fix,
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
      puts "entry=#{File.basename(entry.name)},content=#{issue.content.inner_html}"

      first_node = issue.content.first_element_child
      unless first_node.nil?
        href = first_node['href']
        content = first_node.text

        fmt = '%s: <a href="%s" aria-label="%s, available online">%s</a>'
        markup = format(fmt, content, href, content, href)

        issue.actions << UMPTG::XML::Pipeline::Actions::MarkupAction.new(
                  issue,
                  options: {
                        action: :replace_content,
                        markup: markup,
                        warning_message: \
                            "#{issue.name}, updating #{issue.content.name} content"
                      }
               )
      end
    end
  end
end
