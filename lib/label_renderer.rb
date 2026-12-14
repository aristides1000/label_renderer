# frozen_string_literal: true

require 'erb'

# Renders shipping labels via ERB and reads or writes label files.
module LabelRenderer
  DEFAULT_TEMPLATE = <<~ERB
    CARRIER: <%= carrier.upcase %> | TRACKING: <%= tracking %>
    TO: <%= recipient %> (<%= postal_code %>)
  ERB

  def self.render(shipment:, template: DEFAULT_TEMPLATE)
    data = shipment.respond_to?(:to_h) ? shipment.to_h : {}
    carrier = data.fetch(:carrier, 'SKYDROPX').to_s
    tracking = data.fetch(:tracking, 'N/A').to_s
    recipient = data.fetch(:recipient, 'Customer').to_s
    postal_code = data.fetch(:postal_code, '00000').to_s

    ERB.new(template, trim_mode: '-').result(binding).strip
  end

  def self.save_to_file(path:, shipment:)
    File.open(path, 'w') { |io| io.write(render(shipment: shipment)) }
    File.read(path)
  end
end
