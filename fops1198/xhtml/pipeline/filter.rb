module UMPTG::XHTML::Pipeline
  rq_path = File.join(File.expand_path(File.dirname(__FILE__)), "filter", "*")
  Dir.glob(rq_path).each {|f| require_relative(f) }

  FFILTERS = {
        xhtml_table_link: UMPTG::XHTML::Pipeline::Filter::TableLinkFilter,
        xhtml_figure_id: UMPTG::XHTML::Pipeline::Filter::FigureIdFilter,
        xhtml_figure_caption: UMPTG::XHTML::Pipeline::Filter::FigureCaptionFilter,
        xhtml_note_fix: UMPTG::XHTML::Pipeline::Filter::NoteFixFilter,
      }

  def self.FILTERS
    return FFILTERS
  end
end
