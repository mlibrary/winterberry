module UMPTG::XHTML::Pipeline
  rq_path = File.join(File.expand_path(File.dirname(__FILE__)), "filter", "*")
  Dir.glob(rq_path).each {|f| require_relative(f) }

  FFILTERS = {
        xhtml_object_image: UMPTG::XHTML::Pipeline::Filter::ObjectImageFilter,
      }

  def self.FFILTERS
    return FFILTERS
  end
end
