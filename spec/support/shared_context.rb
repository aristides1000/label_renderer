# frozen_string_literal: true

RSpec.shared_context 'with shipment label attributes' do
  let(:label_data) do
    { carrier: 'dhl', tracking: '1Z999AA10123456784', recipient: 'Ana Perez', postal_code: '06600' }
  end
end
