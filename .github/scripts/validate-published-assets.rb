#!/usr/bin/env ruby
# Validate Pages CMS file references before publishing the generated site.
require "yaml"
require "date"
require "cgi"

ASSET_FIELDS = {
  "_projects" => %w[pdf_file],
  "_publications" => %w[pdf_file],
  "_conjectures" => %w[supporting_files],
  "_books" => %w[cover],
  "_moments" => %w[image],
}.freeze

def front_matter(path)
  source = File.read(path, encoding: "UTF-8")
  match = source.match(/\A---\s*\r?\n(.*?)\r?\n---\s*(?:\r?\n|\z)/m)
  return {} unless match

  YAML.safe_load(match[1], permitted_classes: [Date, Time], aliases: true) || {}
rescue Psych::Exception => error
  warn "Could not parse front matter in #{path}: #{error.message}"
  exit 1
end

def references(value)
  case value
  when String
    [value]
  when Array
    value.flat_map { |item| references(item) }
  when Hash
    candidate = value["path"] || value["url"] || value["src"]
    candidate ? references(candidate) : []
  else
    []
  end
end

errors = []
checked = 0
project_pdf_checks = []

ASSET_FIELDS.each do |directory, fields|
  Dir.glob(File.join(directory, "**", "*.md")).sort.each do |source_path|
    metadata = front_matter(source_path)

    fields.each do |field|
      references(metadata[field]).each do |reference|
        reference = reference.strip
        next if reference.empty?
        next if reference.match?(%r{\A(?:https?:)?//}i)

        local_path = reference.sub(%r{\A/+}, "").split(/[?#]/, 2).first
        if local_path.empty? || local_path.split("/").include?("..")
          errors << "#{source_path}: invalid #{field} path #{reference.inspect}"
          next
        end

        checked += 1
        unless File.file?(local_path)
          errors << "#{source_path}: #{field} points to missing file #{local_path}"
          next
        end

        if directory == "_projects" && field == "pdf_file"
          permalink = metadata["permalink"] || "/research/#{File.basename(source_path, ".md")}/"
          output_path = File.join("_site", permalink.sub(%r{\A/+}, ""))
          output_path = File.join(output_path, "index.html") if permalink.end_with?("/")
          project_pdf_checks << [source_path, output_path, reference]
        end
      end
    end
  end
end

project_pdf_checks.each do |source_path, output_path, reference|
  unless File.file?(output_path)
    errors << "#{source_path}: expected rendered project page #{output_path} was not generated"
    next
  end

  rendered = File.read(output_path, encoding: "UTF-8")
  escaped_reference = CGI.escapeHTML(reference)
  unless rendered.include?(reference) || rendered.include?(escaped_reference)
    errors << "#{source_path}: rendered page #{output_path} does not contain its pdf_file link #{reference}"
  end
end

unless errors.empty?
  warn "CMS asset validation failed:"
  errors.each { |error| warn " - #{error}" }
  exit 1
end

puts "CMS asset validation passed: #{checked} local file reference(s) exist."
puts "Verified #{project_pdf_checks.length} rendered project PDF link(s)."
