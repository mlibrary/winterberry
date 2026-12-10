module UMPTG::EPUB
  require_relative(File.join("pipeline", "filter"))
  require_relative(File.join("pipeline", "tablelinkprocessor"))

  def self.TableLinkProcessor(name, filters: nil, options: {}, logger: nil)
    return UMPTG::EPUB::TableLinkProcessor.new(
                  name,
                  filters: filters,
                  options: options,
                  logger: logger
                )
  end
end
