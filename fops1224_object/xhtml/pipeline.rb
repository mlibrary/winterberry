module UMPTG::EPUB
  require_relative(File.join("pipeline", "filter"))
  require_relative(File.join("pipeline", "objectimageprocessor"))

  def self.ObjectImageProcessor(name, filters: nil, options: {}, logger: nil)
    return UMPTG::EPUB::ObjectImageProcessor.new(
                  name,
                  filters: filters,
                  options: options,
                  logger: logger
                )
  end
end
