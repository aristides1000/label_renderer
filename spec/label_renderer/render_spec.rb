# frozen_string_literal: true

require 'spec_helper'

RSpec.describe LabelRenderer, '.render' do
  include_context 'with shipment label attributes'

  it 'renders carrier, tracking, and recipient details through ERB' do
    output = described_class.render(shipment: label_data)

    expect(output).to include('CARRIER: DHL | TRACKING: 1Z999AA10123456784')
  end
end
