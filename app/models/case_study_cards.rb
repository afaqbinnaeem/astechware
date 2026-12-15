# frozen_string_literal: true

class CaseStudyCards
  GROUP_ORDER = %w[construction logistics_field_service legal real_estate healthcare distribution more].freeze
  INDUSTRY_LABELS = {
    "construction" => "Construction",
    "logistics_field_service" => "Logistics & field service",
    "legal" => "Legal",
    "real_estate" => "Real estate",
    "healthcare" => "Healthcare",
    "distribution" => "Distribution",
    "more" => "More industries"
  }.freeze

  def self.all
    @all ||= YAML.safe_load_file(Rails.root.join("config/case_study_cards.yml"), aliases: false).map do |card|
      card.deep_symbolize_keys
    end.freeze
  end

  def self.featured
    all.select { |card| card[:featured] }.sort_by { |card| card[:position] }
  end

  def self.clients
    ordered(all.select { |card| card[:type] == "client_project" })
  end

  def self.workflows
    ordered(all.reject { |card| card[:type] == "client_project" })
  end

  def self.ordered(cards)
    cards.sort_by { |card| [GROUP_ORDER.index(card[:filter_group]) || 99, card[:position]] }
  end

  def self.filter_type(card)
    card[:type] == "client_project" ? "client" : "workflow"
  end

  def self.label_line(card)
    case card[:type]
    when "client_project"
      "Client project · #{card[:label]} · #{card[:client_name]}"
    when "related_workflow_example"
      "Related workflow example · #{card[:label]} · Sample data"
    else
      "Workflow example · #{card[:label]} · Sample data"
    end
  end

  def self.tracking_type(slug)
    match = all.find { |card| card[:slug] == slug.to_s && card[:anchor].blank? }
    return if match.blank?

    match[:type] == "client_project" ? "client_project" : "workflow_example"
  end

  def self.industry_label(group)
    INDUSTRY_LABELS[group.to_s]
  end

  # Other client projects and workflow examples in the same industry.
  # Cards that live on the current page, including its anchored examples, stay off the list.
  def self.industry_peers(slug)
    current = all.find { |card| card[:slug] == slug.to_s }
    return [] if current.blank?

    ordered(all.select { |card| card[:filter_group] == current[:filter_group] && card[:slug] != current[:slug] })
  end
end
