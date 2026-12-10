module UMPTG::XHTML::Pipeline
  rq_path = File.join(File.expand_path(File.dirname(__FILE__)), "filter", "*")
  Dir.glob(rq_path).each {|f| require_relative(f) }

  FFILTERS = {
        xhtml_table_link: UMPTG::XHTML::Pipeline::Filter::TableLinkFilter,
        xhtml_figure_id: UMPTG::XHTML::Pipeline::Filter::FigureIdFilter,
      }

  def self.FILTERS
    return FFILTERS
  end
end
